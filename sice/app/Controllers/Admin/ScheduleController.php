<?php

namespace App\Controllers\Admin;

use App\Controllers\BaseController;
use App\Models\CandidateModel;
use App\Models\EvaluationPairModel;
use App\Models\JourneyConfigModel;
use DateInterval;
use DateTimeImmutable;
use PhpOffice\PhpSpreadsheet\IOFactory;
use PhpOffice\PhpSpreadsheet\Reader\Csv;

/**
 * Controlador para importar el padrón de aspirantes (Excel/CSV),
 * resguardar la plantilla protegida con contraseña y generar la agenda en MySQL.
 */
class ScheduleController extends BaseController
{
    /**
     * Procesa el archivo del padrón, configura la jornada/plantilla
     * y genera los registros de entrevistas en la tabla `candidates`.
     *
     * @return \CodeIgniter\HTTP\ResponseInterface
     */
    public function importAndGenerate()
    {
        try {
            $padronFile = $this->request->getFile('padron_file');
            if (! $padronFile || ! $padronFile->isValid()) {
                return $this->response->setStatusCode(400)->setJSON([
                    'status'  => 'error',
                    'message' => 'Debes seleccionar un archivo válido de padrón (.xlsx, .xls o .csv).',
                ]);
            }

            $ext = strtolower($padronFile->getClientExtension() ?: $padronFile->getExtension());
            if (! in_array($ext, ['xlsx', 'xls', 'csv'], true)) {
                return $this->response->setStatusCode(400)->setJSON([
                    'status'  => 'error',
                    'message' => 'Formato no soportado. Usa archivos .xlsx, .xls o .csv.',
                ]);
            }

            // Leer matriz de filas con PhpSpreadsheet
            $matrix = $this->readSpreadsheetMatrix($padronFile->getTempName(), $ext);
            if (empty($matrix)) {
                return $this->response->setStatusCode(400)->setJSON([
                    'status'  => 'error',
                    'message' => 'El archivo del padrón está vacío o no pudo leerse.',
                ]);
            }

            // Detectar fila de encabezados y columnas clave
            $headerInfo = $this->detectHeaders($matrix);
            if ($headerInfo === null) {
                return $this->response->setStatusCode(400)->setJSON([
                    'status'  => 'error',
                    'message' => 'No se encontraron las columnas esperadas (Folio, Clave/SIAP, Nombre, Estatus) en las primeras 15 filas.',
                ]);
            }

            // Obtener estatus permitidos enviados desde el frontend
            $rawAllowed = $this->request->getPost('allowed_statuses');
            $allowedStatuses = json_decode((string) $rawAllowed, true);
            if (! is_array($allowedStatuses)) {
                $allowedStatuses = [];
            }
            $allowedNormSet = [];
            foreach ($allowedStatuses as $st) {
                $allowedNormSet[$this->normalizeText((string) $st)] = true;
            }

            // Extraer aspirantes aptos sin duplicar folios
            $seenFolios = [];
            $eligibleRecords = [];
            $colMap = $headerInfo['cols'];

            for ($r = $headerInfo['headerRow'] + 1; $r < count($matrix); $r++) {
                $row = $matrix[$r];
                if (! is_array($row)) {
                    continue;
                }

                $folio   = $colMap['folio'] !== -1 ? trim((string) ($row[$colMap['folio']] ?? '')) : '';
                $claveId = $colMap['clave'] !== -1 ? trim((string) ($row[$colMap['clave']] ?? '')) : '';
                $nombre  = $colMap['nombre'] !== -1 ? trim((string) ($row[$colMap['nombre']] ?? '')) : '';
                $estatus = $colMap['estatus'] !== -1 ? trim((string) ($row[$colMap['estatus']] ?? 'Sin estatus')) : 'Sin estatus';

                if ($folio === '' && $claveId === '' && $nombre === '') {
                    continue;
                }

                // Saltar registros incompletos o con folio duplicado
                if ($folio === '' || $claveId === '' || $nombre === '') {
                    continue;
                }
                if (isset($seenFolios[$folio])) {
                    continue;
                }

                // Aplicar filtro de estatus si hay estatus seleccionados
                $normStatus = $this->normalizeText($estatus);
                if (! empty($allowedNormSet) && ! isset($allowedNormSet[$normStatus])) {
                    continue;
                }

                $seenFolios[$folio] = true;
                $eligibleRecords[] = [
                    'folio'   => $folio,
                    'claveId' => $claveId,
                    'nombre'  => $nombre,
                    'estatus' => $estatus,
                ];
            }

            if (empty($eligibleRecords)) {
                return $this->response->setStatusCode(422)->setJSON([
                    'status'  => 'error',
                    'message' => 'No quedaron aspirantes aptos después de aplicar los filtros de estatus y validar campos obligatorios.',
                ]);
            }

            // Validar parejas activas
            $pairModel = new EvaluationPairModel();
            $activePairs = $pairModel->where('active', 1)->orderBy('id', 'ASC')->findAll();
            if (empty($activePairs)) {
                return $this->response->setStatusCode(422)->setJSON([
                    'status'  => 'error',
                    'message' => 'No hay parejas evaluadoras activas en la base de datos.',
                ]);
            }

            // Nomenclatura y parámetros de jornada
            $entidad  = strtoupper(trim((string) ($this->request->getPost('entidad') ?: 'TAB')));
            $junta    = strtoupper(trim((string) ($this->request->getPost('junta') ?: 'JDE02')));
            $distrito = trim((string) ($this->request->getPost('distrito') ?: '02'));

            $startTime = trim((string) ($this->request->getPost('start_time') ?: '09:00'));
            $endTime   = trim((string) ($this->request->getPost('end_time') ?: '14:00'));
            $duration  = max(10, (int) ($this->request->getPost('duration') ?: 60));

            $rawPeriods = $this->request->getPost('periods');
            $periods = json_decode((string) $rawPeriods, true);
            if (! is_array($periods) || empty($periods)) {
                $periods = [['startDate' => date('Y-m-d'), 'days' => 1]];
            }

            $uniqueDates = $this->expandPeriodsToDates($periods);
            if (empty($uniqueDates)) {
                return $this->response->setStatusCode(422)->setJSON([
                    'status'  => 'error',
                    'message' => 'Debes configurar al menos una fecha de inicio válida.',
                ]);
            }

            // Guardar plantilla protegida (si se adjuntó) y cifrar contraseña con CI4 Encrypter
            $templateStoredPath = null;
            $templateFile = $this->request->getFile('template_file');
            if ($templateFile && $templateFile->isValid() && ! $templateFile->hasMoved()) {
                $uploadDir = WRITEPATH . 'uploads/templates';
                if (! is_dir($uploadDir)) {
                    mkdir($uploadDir, 0775, true);
                }
                $newName = 'plantilla_' . time() . '.' . ($templateFile->getClientExtension() ?: 'xlsx');
                $templateFile->move($uploadDir, $newName);
                $templateStoredPath = 'uploads/templates/' . $newName;
            }

            $rawPassword = (string) $this->request->getPost('template_password');
            $encryptedPassword = null;
            if ($rawPassword !== '') {
                $encrypter = service('encrypter');
                $encryptedPassword = base64_encode($encrypter->encrypt($rawPassword));
            }

            // Guardar configuración de jornada en `journey_configs` adaptándose a las columnas reales de la tabla
            $db = \Config\Database::connect();
            $configFields = $db->getFieldNames('journey_configs');

            $configModel = new JourneyConfigModel();
            $existingConfig = $configModel->orderBy('id', 'DESC')->first();

            $candidateConfigData = [
                'entidad'               => $entidad,
                'junta'                 => $junta,
                'junta_distrital'       => $junta,
                'distrito'              => $distrito,
                'prefijo_distrito'      => $distrito,
                'start_time'            => strlen($startTime) === 5 ? $startTime . ':00' : $startTime,
                'end_time'              => strlen($endTime) === 5 ? $endTime . ':00' : $endTime,
                'duration_minutes'      => $duration,
                'periods_json'          => json_encode($periods, JSON_UNESCAPED_UNICODE),
                'template_path'         => $templateStoredPath ?? ($existingConfig['template_path'] ?? null),
                'template_password'     => $encryptedPassword ?? ($existingConfig['template_password'] ?? null),
                'template_password_enc' => $encryptedPassword ?? ($existingConfig['template_password_enc'] ?? null),
            ];

            // Filtrar solo las columnas que realmente existen en `journey_configs`
            $configData = array_intersect_key($candidateConfigData, array_flip($configFields));

            if ($existingConfig) {
                $configModel->update($existingConfig['id'], $configData);
            } else {
                $configModel->insert($configData);
            }

            // Generar bloques horarios por fecha y pareja activa
            $slots = $this->buildTimeSlots($uniqueDates, $startTime, $endTime, $duration, $activePairs);
            if (empty($slots)) {
                return $this->response->setStatusCode(422)->setJSON([
                    'status'  => 'error',
                    'message' => 'El rango de Hora Inicio a Hora Fin no genera bloques de ' . $duration . ' minutos.',
                ]);
            }

            $candidateModel = new CandidateModel();
            $db->transStart();

            // Limpiar agenda anterior antes de generar la nueva programación
            $candidateModel->emptyTable();

            $assignLimit = min(count($eligibleRecords), count($slots));
            $rowsToInsert = [];

            for ($i = 0; $i < $assignLimit; $i++) {
                $rec  = $eligibleRecords[$i];
                $slot = $slots[$i];
                $formattedFolio = $this->formatFolio($rec['folio'], $distrito, $i + 1);
                $isSiap = (bool) preg_match('/^(siap|\d+$)/i', $rec['claveId']);

                $rowsToInsert[] = [
                    'interview_date' => $slot['date'],
                    'folio'          => $formattedFolio,
                    'clave_id'       => $rec['claveId'],
                    'tipo_clave'     => $isSiap ? 'SIAP' : 'Clave de Elector',
                    'full_name'      => $rec['nombre'],
                    'figura'         => 'Ambas',
                    'estatus_padron' => $rec['estatus'],
                    'start_time'     => $slot['start_time'],
                    'end_time'       => $slot['end_time'],
                    'pair_id'        => $slot['pair_id'],
                    'status'         => 'pendiente',
                    'arrival_time'   => null,
                ];
            }

            if (! empty($rowsToInsert)) {
                $candidateModel->insertBatch($rowsToInsert);
            }

            $db->transComplete();

            if ($db->transStatus() === false) {
                throw new \RuntimeException('Falló la transacción al guardar la agenda en MySQL.');
            }

            $datesInDb = $candidateModel->select('interview_date')
                ->distinct()
                ->orderBy('interview_date', 'ASC')
                ->findColumn('interview_date') ?? [];

            $extraMsg = $assignLimit < count($eligibleRecords)
                ? ' (Nota: se agendaron ' . $assignLimit . ' de ' . count($eligibleRecords) . ' aptos por límite de capacidad horaria).'
                : '.';

            return $this->response->setJSON([
                'status'  => 'ok',
                'message' => 'Se guardaron ' . $assignLimit . ' aspirantes en MySQL en ' . count($uniqueDates) . ' día(s)' . $extraMsg,
                'dates'   => $datesInDb,
            ]);
        } catch (\Throwable $e) {
            log_message('error', '[ScheduleController::importAndGenerate] ' . $e->getMessage());

            return $this->response->setStatusCode(500)->setJSON([
                'status'  => 'error',
                'message' => 'Error en servidor: ' . $e->getMessage(),
            ]);
        }
    }

    /**
     * Lee un archivo .xlsx, .xls o .csv y retorna una matriz bidimensional de celdas.
     *
     * @param string $filePath
     * @param string $extension
     * @return array<int, array<int, mixed>>
     */
    private function readSpreadsheetMatrix(string $filePath, string $extension): array
    {
        if ($extension === 'csv') {
            $reader = new Csv();
            // Detectar delimitador común en CSV exportados desde Excel en español (; o ,)
            $sample = (string) file_get_contents($filePath, false, null, 0, 2048);
            $semicolons = substr_count($sample, ';');
            $commas     = substr_count($sample, ',');
            $reader->setDelimiter($semicolons > $commas ? ';' : ',');
            $reader->setEnclosure('"');
            $reader->setInputEncoding('UTF-8');
        } else {
            $reader = IOFactory::createReaderForFile($filePath);
            $reader->setReadDataOnly(true);
        }

        $spreadsheet = $reader->load($filePath);
        $sheet = $spreadsheet->getActiveSheet();

        return $sheet->toArray('', false, false, false);
    }

    /**
     * Busca dentro de las primeras 15 filas los índices de columnas clave.
     *
     * @param array<int, array<int, mixed>> $matrix
     * @return array{headerRow: int, cols: array<string, int>}|null
     */
    private function detectHeaders(array $matrix): ?array
    {
        $limit = min(count($matrix), 15);
        for ($r = 0; $r < $limit; $r++) {
            $row = $matrix[$r] ?? [];
            if (! is_array($row)) {
                continue;
            }

            $folioIdx = -1;
            $claveIdx = -1;
            $nombreIdx = -1;
            $estatusIdx = -1;

            foreach ($row as $idx => $cell) {
                $norm = $this->normalizeText((string) $cell);
                if ($norm === '') {
                    continue;
                }

                if ($folioIdx === -1 && str_contains($norm, 'folio')) {
                    $folioIdx = $idx;
                }
                if ($claveIdx === -1 && (str_contains($norm, 'clave') || str_contains($norm, 'siap') || str_contains($norm, 'elector'))) {
                    $claveIdx = $idx;
                }
                if ($nombreIdx === -1 && str_contains($norm, 'nombre') && ! str_contains($norm, 'archivo')) {
                    $nombreIdx = $idx;
                }
                if ($estatusIdx === -1 && (str_contains($norm, 'estatus') || str_contains($norm, 'estado'))) {
                    $estatusIdx = $idx;
                }
            }

            $matched = count(array_filter([$folioIdx, $claveIdx, $nombreIdx, $estatusIdx], fn ($v) => $v !== -1));
            if ($matched >= 3) {
                return [
                    'headerRow' => $r,
                    'cols'      => [
                        'folio'   => $folioIdx,
                        'clave'   => $claveIdx,
                        'nombre'  => $nombreIdx,
                        'estatus' => $estatusIdx,
                    ],
                ];
            }
        }

        return null;
    }

    /**
     * Normaliza cadenas (sin acentos, minúsculas, espacios colapsados).
     */
    private function normalizeText(string $text): string
    {
        $text = trim($text);
        if ($text === '') {
            return '';
        }
        $trans = @iconv('UTF-8', 'ASCII//TRANSLIT//IGNORE', $text);
        $clean = $trans !== false ? $trans : $text;
        $clean = strtolower($clean);
        $clean = preg_replace('/[^a-z0-9\s]+/', ' ', $clean) ?? $clean;
        $clean = preg_replace('/\s+/', ' ', $clean) ?? $clean;

        return trim($clean);
    }

    /**
     * Expande múltiples periodos ({startDate, days}) en un arreglo ordenado de fechas YYYY-MM-DD.
     *
     * @param array<int, mixed> $periods
     * @return array<int, string>
     */
    private function expandPeriodsToDates(array $periods): array
    {
        $dateMap = [];

        foreach ($periods as $period) {
            if (! is_array($period)) {
                continue;
            }
            $startStr = trim((string) ($period['startDate'] ?? ''));
            $days     = max(1, (int) ($period['days'] ?? 1));

            if ($startStr === '') {
                continue;
            }

            try {
                $startDt = new DateTimeImmutable($startStr);
            } catch (\Throwable) {
                continue;
            }

            for ($i = 0; $i < $days; $i++) {
                $current = $startDt->add(new DateInterval('P' . $i . 'D'))->format('Y-m-d');
                $dateMap[$current] = true;
            }
        }

        $dates = array_keys($dateMap);
        sort($dates);

        return $dates;
    }

    /**
     * Construye los bloques horarios por fecha y pareja activa.
     *
     * @param array<int, string> $dates
     * @param string $startTime
     * @param string $endTime
     * @param int $durationMinutes
     * @param array<int, array<string, mixed>> $activePairs
     * @return array<int, array<string, mixed>>
     */
    private function buildTimeSlots(array $dates, string $startTime, string $endTime, int $durationMinutes, array $activePairs): array
    {
        $startParts = explode(':', $startTime);
        $endParts   = explode(':', $endTime);

        $startMin = ((int) ($startParts[0] ?? 9) * 60) + (int) ($startParts[1] ?? 0);
        $endMin   = ((int) ($endParts[0] ?? 14) * 60) + (int) ($endParts[1] ?? 0);

        if ($endMin <= $startMin || $durationMinutes <= 0) {
            return [];
        }

        $fmt = static fn (int $mins): string => sprintf('%02d:%02d:00', intdiv($mins, 60), $mins % 60);

        $slots = [];
        foreach ($dates as $date) {
            for ($t = $startMin; ($t + $durationMinutes) <= $endMin; $t += $durationMinutes) {
                $ini = $fmt($t);
                $fin = $fmt($t + $durationMinutes);
                foreach ($activePairs as $pair) {
                    $slots[] = [
                        'date'       => $date,
                        'start_time' => $ini,
                        'end_time'   => $fin,
                        'pair_id'    => (int) $pair['id'],
                    ];
                }
            }
        }

        return $slots;
    }

    /**
     * Formatea el folio con el número consecutivo o prefijo a 4 dígitos (ej. 02-0001).
     */
    private function formatFolio(string $rawFolio, string $distrito, int $index): string
    {
        $dist = $distrito !== '' ? $distrito : '02';
        if (str_contains($rawFolio, '-')) {
            $parts  = explode('-', $rawFolio, 2);
            $prefix = trim($parts[0]) !== '' ? trim($parts[0]) : $dist;
            $digits = preg_replace('/\D+/', '', $parts[1]) ?? '';
            if ($digits !== '') {
                return $prefix . '-' . str_pad($digits, 4, '0', STR_PAD_LEFT);
            }
        }

        $digits = preg_replace('/\D+/', '', $rawFolio) ?? '';
        if ($digits !== '') {
            return $dist . '-' . str_pad($digits, 4, '0', STR_PAD_LEFT);
        }

        return $dist . '-' . str_pad((string) $index, 4, '0', STR_PAD_LEFT);
    }
}