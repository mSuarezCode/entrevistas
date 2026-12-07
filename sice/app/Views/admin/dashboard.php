<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SICE - Panel de Administrador</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/xlsx@0.18.5/dist/xlsx.full.min.js"></script>
    <style>
        body { background-color: #f1f5f9; color: #1e293b; }
        .navbar-sice { background: linear-gradient(135deg, #0f172a 0%, #1e1b4b 100%); }
        .card-sice { background: #fff; border: 1px solid #e2e8f0; border-radius: 12px; }
        .table-grouped tbody tr.row-top td { border-top: 2px solid #cbd5e1; }
        .cell-merged { background-color: #f8fafc; border-right: 1px solid #e2e8f0; vertical-align: middle !important; }
    </style>
</head>
<body>
    <nav class="navbar navbar-dark navbar-sice py-2">
        <div class="container-fluid px-4">
            <span class="navbar-brand fw-bold">
                <i class="bi bi-clipboard2-data-fill me-2"></i>SICE • Administración Distrital
            </span>
            <div class="d-flex align-items-center gap-3">
                <span class="text-white-50 small">
                    <i class="bi bi-person-circle me-1"></i><?= esc($user->username ?? 'Admin') ?>
                </span>
                <a href="<?= site_url('logout') ?>" class="btn btn-sm btn-outline-light">
                    <i class="bi bi-box-arrow-right me-1"></i>Salir
                </a>
            </div>
        </div>
    </nav>

<main class="container-fluid px-4 py-4">
    <div class="d-flex flex-wrap justify-content-between align-items-center gap-3 mb-4">
        <div>
            <h4 class="fw-bold mb-1">Panel de Control y Seguimiento de Entrevistas</h4>
            <p class="text-muted small mb-0">Conectado a MySQL + CodeIgniter Shield.</p>
        </div>
        <div class="d-flex flex-wrap gap-2">
            <button type="button" class="btn btn-outline-dark bg-white fw-semibold" data-bs-toggle="modal" data-bs-target="#scheduleModal" onclick="initScheduleModal()">
                <i class="bi bi-calendar2-plus-fill me-1"></i>Configurar Agenda y Excel
            </button>
            <a href="<?= site_url('admin/collection/concentrado') ?>" class="btn btn-primary fw-semibold">
                <i class="bi bi-file-earmark-spreadsheet-fill me-1"></i>Concentrado .xlsx
            </a>
            <a href="<?= site_url('admin/collection/zip') ?>" class="btn btn-success fw-semibold">
                <i class="bi bi-file-earmark-zip-fill me-1"></i>Descargar .ZIP
            </a>
        </div>
    </div>

    <!-- Filtros AJAX -->
    <div class="card-sice p-3 mb-4">
        <div class="row g-2 align-items-end">
            <div class="col-md-3">
                <label class="form-label small fw-semibold mb-1">Fecha de Jornada</label>
                <select id="filterDate" class="form-select form-select-sm" onchange="loadAdminGrid()">
                    <option value="">Todas las fechas</option>
                    <?php foreach ($dates as $d): ?>
                        <option value="<?= esc($d) ?>"><?= esc($d) ?></option>
                    <?php endforeach; ?>
                </select>
            </div>
            <div class="col-md-3">
                <label class="form-label small fw-semibold mb-1">Pareja Evaluadora</label>
                <select id="filterPair" class="form-select form-select-sm" onchange="loadAdminGrid()">
                    <option value="all">Todas las parejas (<?= count($pairs) ?>)</option>
                    <?php foreach ($pairs as $p): ?>
                        <option value="<?= esc($p['id']) ?>"><?= esc($p['pair_name']) ?></option>
                    <?php endforeach; ?>
                </select>
            </div>
            <div class="col-md-4">
                <label class="form-label small fw-semibold mb-1">Buscar Aspirante</label>
                <input type="text" id="filterSearch" class="form-control form-control-sm" placeholder="Folio, Nombre o Clave/SIAP..." onkeyup="loadAdminGrid()">
            </div>
            <div class="col-md-2">
                <button type="button" class="btn btn-dark btn-sm w-100" onclick="loadAdminGrid()">
                    <i class="bi bi-arrow-clockwise me-1"></i>Actualizar
                </button>
            </div>
        </div>
    </div>

    <!-- Tabla Agrupada -->
    <div class="card-sice overflow-hidden">
        <div class="table-responsive">
            <table class="table table-grouped mb-0 align-middle">
                <thead class="table-light">
                    <tr>
                        <th style="width: 32%;">Entrevistado / Horario / Pareja</th>
                        <th style="width: 32%;">Entrevistador Asignado</th>
                        <th style="width: 18%;" class="text-center">Calificación</th>
                        <th style="width: 18%;" class="text-center">Archivo</th>
                    </tr>
                </thead>
                <tbody id="gridBody">
                    <tr><td colspan="4" class="text-center py-4 text-muted">Cargando registros...</td></tr>
                </tbody>
            </table>
        </div>
    </div>
</main>

<!-- MODAL: CONFIGURAR AGENDA Y EXCEL -->
<div class="modal fade" id="scheduleModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-xl modal-dialog-centered modal-dialog-scrollable">
        <div class="modal-content border-0 shadow-lg rounded-4">
            <div class="modal-header text-white" style="background-color: #0f172a;">
                <h5 class="modal-title fw-bold">
                    <i class="bi bi-file-earmark-spreadsheet-fill me-2"></i>Importar Padrón Excel y Generar Agenda en MySQL
                </h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body p-4">
                <div class="row g-3 mb-3">
                    <div class="col-md-7">
                        <label class="form-label small fw-bold">1. Archivo Padrón de Aspirantes (.xlsx, .xls, .csv) *</label>
                        <input type="file" id="padronFileInput" class="form-control form-control-sm" accept=".xlsx,.xls,.csv" onchange="previewPadronExcel(this)">
                        <small class="text-muted">Detecta automáticamente Folio, Clave/SIAP, Nombre y Estatus.</small>
                    </div>
                    <div class="col-md-5">
                        <label class="form-label small fw-bold">2. Plantilla de Evaluación con Contraseña (.xlsx)</label>
                        <div class="input-group input-group-sm">
                            <input type="file" id="templateFileInput" class="form-control" accept=".xlsx,.xls,.xlsm">
                            <input type="password" id="templatePwdInput" class="form-control" placeholder="Contraseña del archivo">
                        </div>
                        <small class="text-muted">Se almacena cifrada en el servidor para clonarse por folio.</small>
                    </div>
                </div>

                <!-- Diagnóstico previo del archivo -->
                <div id="padronPreviewBox" class="card-sice p-3 mb-3 bg-light" style="display: none;">
                    <div class="fw-bold small text-primary mb-2" id="padronSummaryTitle"></div>
                    <div class="bg-white p-2 px-3 rounded border mb-2">
                        <div class="small fw-bold mb-1">Selecciona qué valores de <em>Estatus</em> pasan a entrevista:</div>
                        <div id="statusCheckboxesBox" class="d-flex flex-wrap gap-3 small"></div>
                    </div>
                    <div class="table-responsive bg-white rounded border" style="max-height: 180px;">
                        <table class="table table-sm table-bordered small mb-0">
                            <thead class="table-light">
                                <tr>
                                    <th>Folio</th>
                                    <th>Clave / SIAP</th>
                                    <th>Nombre</th>
                                    <th>Estatus</th>
                                </tr>
                            </thead>
                            <tbody id="padronPreviewBody"></tbody>
                        </table>
                    </div>
                </div>

                <!-- Nomenclatura -->
                <div class="card-sice p-3 mb-3">
                    <div class="small fw-bold text-primary mb-2">3. Nomenclatura Oficial de Archivos Descargables</div>
                    <div class="row g-2 align-items-end">
                        <div class="col-4 col-md-2">
                            <label class="form-label small fw-semibold mb-1">Entidad</label>
                            <input type="text" id="cfgEntidad" class="form-control form-control-sm text-uppercase font-monospace" value="TAB" oninput="updateNamingPreview()">
                        </div>
                        <div class="col-4 col-md-3">
                            <label class="form-label small fw-semibold mb-1">Junta Distrital</label>
                            <input type="text" id="cfgJunta" class="form-control form-control-sm text-uppercase font-monospace" value="JDE02" oninput="updateNamingPreview()">
                        </div>
                        <div class="col-4 col-md-2">
                            <label class="form-label small fw-semibold mb-1">Prefijo Distrito</label>
                            <input type="text" id="cfgDistrito" class="form-control form-control-sm font-monospace" value="02" oninput="updateNamingPreview()">
                        </div>
                        <div class="col-12 col-md-5">
                            <div class="p-2 rounded bg-light border small">
                                Vista previa: <code class="fw-bold text-dark" id="namingPreview">TAB_JDE02_02-0001_E1.xlsx</code>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Múltiples Periodos de Fechas + Horarios -->
                <div class="card-sice p-3">
                    <div class="d-flex justify-content-between align-items-center mb-2">
                        <span class="small fw-bold text-primary">4. Periodos de Atención (Fechas de Inicio y Días de Trabajo)</span>
                        <button type="button" class="btn btn-outline-primary btn-sm py-0 px-2" onclick="addPeriodRow()">
                            + Agregar otra fecha / periodo
                        </button>
                    </div>
                    <div id="periodsContainer" class="d-flex flex-column gap-2 mb-3"></div>

                    <div class="row g-3 pt-2 border-top">
                        <div class="col-md-4">
                            <label class="form-label small fw-semibold">Hora Inicio</label>
                            <input type="time" id="cfgStartTime" class="form-control form-control-sm" value="09:00">
                        </div>
                        <div class="col-md-4">
                            <label class="form-label small fw-semibold">Hora Fin</label>
                            <input type="time" id="cfgEndTime" class="form-control form-control-sm" value="14:00">
                        </div>
                        <div class="col-md-4">
                            <label class="form-label small fw-semibold">Duración por Entrevista</label>
                            <select id="cfgDuration" class="form-select form-select-sm">
                                <option value="30">30 minutos</option>
                                <option value="45">45 minutos</option>
                                <option value="60" selected>60 minutos</option>
                            </select>
                        </div>
                    </div>
                </div>

                <div id="scheduleFeedback" class="mt-3"></div>
            </div>
            <div class="modal-footer border-0">
                <button type="button" class="btn btn-light" data-bs-dismiss="modal">Cerrar</button>
                <button type="button" id="btnSubmitSchedule" class="btn btn-primary fw-semibold" onclick="submitScheduleToBackend()">
                    <i class="bi bi-cloud-upload-fill me-1"></i>Guardar en MySQL y Generar Agenda
                </button>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    let schedulePeriods = [{ id: 1, startDate: '2026-11-25', days: 2 }];
    let previewRows = [];
    let allowedStatuses = new Set();

    function initScheduleModal() {
        renderPeriods();
        updateNamingPreview();
    }

    function updateNamingPreview() {
        const ent = (document.getElementById('cfgEntidad').value || 'TAB').toUpperCase();
        const junta = (document.getElementById('cfgJunta').value || 'JDE02').toUpperCase();
        const dist = document.getElementById('cfgDistrito').value || '02';
        document.getElementById('namingPreview').textContent = `${ent}_${junta}_${dist}-0001_E1.xlsx`;
    }

    function addPeriodRow() {
        schedulePeriods.push({ id: Date.now(), startDate: '2026-11-28', days: 1 });
        renderPeriods();
    }

    function removePeriodRow(id) {
        if (schedulePeriods.length <= 1) return;
        schedulePeriods = schedulePeriods.filter(p => p.id !== id);
        renderPeriods();
    }

    function updatePeriod(id, key, val) {
        const p = schedulePeriods.find(x => x.id === id);
        if (p) p[key] = key === 'days' ? Math.max(1, parseInt(val) || 1) : val;
    }

    function renderPeriods() {
        document.getElementById('periodsContainer').innerHTML = schedulePeriods.map((p, idx) => `
            <div class="row g-2 align-items-center bg-light p-2 rounded border">
                <div class="col-md-2"><span class="badge bg-dark">Periodo ${idx + 1}</span></div>
                <div class="col-md-5">
                    <label class="small fw-semibold">Fecha de Inicio</label>
                    <input type="date" class="form-control form-control-sm" value="${p.startDate}" onchange="updatePeriod(${p.id}, 'startDate', this.value)">
                </div>
                <div class="col-md-4">
                    <label class="small fw-semibold">Días de Trabajo</label>
                    <input type="number" class="form-control form-control-sm" min="1" max="30" value="${p.days}" onchange="updatePeriod(${p.id}, 'days', this.value)">
                </div>
                <div class="col-md-1 text-end">
                    ${schedulePeriods.length > 1 ? `<button type="button" class="btn btn-sm btn-outline-danger py-0" onclick="removePeriodRow(${p.id})"><i class="bi bi-trash"></i></button>` : ''}
                </div>
            </div>
        `).join('');
    }

    function previewPadronExcel(input) {
        const file = input.files[0];
        if (!file) return;
        const reader = new FileReader();
        reader.onload = function(e) {
            const wb = XLSX.read(new Uint8Array(e.target.result), { type: 'array' });
            const matrix = XLSX.utils.sheet_to_json(wb.Sheets[wb.SheetNames[0]], { header: 1, defval: '' });

            let hIdx = -1, fCol = -1, cCol = -1, nCol = -1, eCol = -1;
            for (let r = 0; r < Math.min(matrix.length, 15); r++) {
                const norm = matrix[r].map(v => String(v).normalize('NFD').replace(/[\u0300-\u036f]/g, '').toLowerCase());
                fCol = norm.findIndex(h => h.includes('folio'));
                cCol = norm.findIndex(h => h.includes('clave') || h.includes('siap') || h.includes('elector'));
                nCol = norm.findIndex(h => h.includes('nombre') && !h.includes('archivo'));
                eCol = norm.findIndex(h => h.includes('estatus') || h.includes('estado'));
                if ([fCol, cCol, nCol, eCol].filter(x => x !== -1).length >= 3) {
                    hIdx = r;
                    break;
                }
            }
            if (hIdx === -1) return;

            previewRows = [];
            allowedStatuses.clear();
            const allSt = new Set();

            for (let r = hIdx + 1; r < matrix.length; r++) {
                const row = matrix[r];
                const folio = fCol !== -1 ? String(row[fCol]).trim() : '';
                const clave = cCol !== -1 ? String(row[cCol]).trim() : '';
                const nombre = nCol !== -1 ? String(row[nCol]).trim() : '';
                const estatus = eCol !== -1 ? String(row[eCol]).trim() : 'Sin estatus';
                if (!folio && !clave && !nombre) continue;

                previewRows.push({ folio, clave, nombre, estatus });
                allSt.add(estatus);
                if (!estatus.toLowerCase().includes('no acreditado') && !estatus.toLowerCase().includes('cancelado')) {
                    allowedStatuses.add(estatus);
                }
            }

            document.getElementById('padronPreviewBox').style.display = 'block';

            const renderPreviewTable = () => {
                const filtered = previewRows.filter(r => allowedStatuses.has(r.estatus));
                document.getElementById('padronSummaryTitle').innerHTML =
                    `Archivo "${file.name}": <strong>${previewRows.length}</strong> leídos &bull; <span class="text-success"><strong>${filtered.length}</strong> aptos seleccionados para agendar</span>`;

                document.getElementById('padronPreviewBody').innerHTML = filtered.slice(0, 25).map(r => `
                    <tr><td>${r.folio}</td><td>${r.clave}</td><td>${r.nombre}</td><td>${r.estatus}</td></tr>
                `).join('') || `<tr><td colspan="4" class="text-center text-muted py-2">Selecciona al menos un estatus arriba.</td></tr>`;
            };

            const statusBox = document.getElementById('statusCheckboxesBox');
            statusBox.innerHTML = [...allSt].map((st, i) => {
                const count = previewRows.filter(r => r.estatus === st).length;
                return `
                    <div class="form-check form-check-inline">
                        <input class="form-check-input status-filter-chk" type="checkbox" id="st_${i}" ${allowedStatuses.has(st) ? 'checked' : ''}>
                        <label class="form-check-label" for="st_${i}">${st} <span class="badge bg-light text-dark border">${count}</span></label>
                    </div>
                `;
            }).join('');

            [...allSt].forEach((st, i) => {
                const chk = document.getElementById(`st_${i}`);
                if (chk) {
                    chk.addEventListener('change', (ev) => {
                        if (ev.target.checked) {
                            allowedStatuses.add(st);
                        } else {
                            allowedStatuses.delete(st);
                        }
                        renderPreviewTable();
                    });
                }
            });

            renderPreviewTable();
        };
        reader.readAsArrayBuffer(file);
    }

    async function submitScheduleToBackend() {
        const fileInput = document.getElementById('padronFileInput');
        if (!fileInput.files || !fileInput.files[0]) {
            document.getElementById('scheduleFeedback').innerHTML = `<div class="alert alert-danger py-2 small">Selecciona primero el archivo Excel del padrón.</div>`;
            return;
        }

        const btn = document.getElementById('btnSubmitSchedule');
        btn.disabled = true;
        btn.innerHTML = `<span class="spinner-border spinner-border-sm me-1"></span>Procesando en servidor...`;

        const formData = new FormData();
        formData.append('padron_file', fileInput.files[0]);
        const tplInput = document.getElementById('templateFileInput');
        if (tplInput.files && tplInput.files[0]) {
            formData.append('template_file', tplInput.files[0]);
        }
        formData.append('template_password', document.getElementById('templatePwdInput').value);
        formData.append('entidad', document.getElementById('cfgEntidad').value);
        formData.append('junta', document.getElementById('cfgJunta').value);
        formData.append('distrito', document.getElementById('cfgDistrito').value);
        formData.append('allowed_statuses', JSON.stringify([...allowedStatuses]));
        formData.append('periods', JSON.stringify(schedulePeriods));
        formData.append('start_time', document.getElementById('cfgStartTime').value);
        formData.append('end_time', document.getElementById('cfgEndTime').value);
        formData.append('duration', document.getElementById('cfgDuration').value);

        try {
            const res = await fetch('<?= site_url('admin/schedule/import-padron') ?>', {
                method: 'POST',
                body: formData
            });
            const json = await res.json();

            if (!res.ok || json.status !== 'ok') {
                document.getElementById('scheduleFeedback').innerHTML = `<div class="alert alert-danger py-2 small">${json.message || 'Error al importar.'}</div>`;
            } else {
                document.getElementById('scheduleFeedback').innerHTML = `<div class="alert alert-success py-2 small">${json.message}</div>`;
                if (json.dates) {
                    const dateSel = document.getElementById('filterDate');
                    dateSel.innerHTML = `<option value="">Todas las fechas</option>` + json.dates.map(d => `<option value="${d}">${d}</option>`).join('');
                }
                await loadAdminGrid();
                setTimeout(() => bootstrap.Modal.getInstance(document.getElementById('scheduleModal')).hide(), 900);
            }
        } catch (err) {
            document.getElementById('scheduleFeedback').innerHTML = `<div class="alert alert-danger py-2 small">Error de red al conectar con el servidor.</div>`;
        } finally {
            btn.disabled = false;
            btn.innerHTML = `<i class="bi bi-cloud-upload-fill me-1"></i>Guardar en MySQL y Generar Agenda`;
        }
    }

    async function loadAdminGrid() {
        const date = document.getElementById('filterDate').value;
        const pairId = document.getElementById('filterPair').value;
        const search = document.getElementById('filterSearch').value;

        const params = new URLSearchParams({ date, pair_id: pairId, search });
        const res = await fetch(`<?= site_url('admin/data') ?>?${params.toString()}`);
        const json = await res.json();

        const tbody = document.getElementById('gridBody');
        if (!json.data || json.data.length === 0) {
            tbody.innerHTML = `<tr><td colspan="4" class="text-center py-4 text-muted">Aún no hay aspirantes importados en la agenda.</td></tr>`;
            return;
        }

        tbody.innerHTML = json.data.map(c => {
            const e1Score = c.eval1 && c.eval1.uploaded_at ? `SE: ${c.eval1.score_se || '-'} | CAE: ${c.eval1.score_cae || '-'}` : '<span class="text-muted fst-italic">Pendiente</span>';
            const e2Score = c.eval2 && c.eval2.uploaded_at ? `SE: ${c.eval2.score_se || '-'} | CAE: ${c.eval2.score_cae || '-'}` : '<span class="text-muted fst-italic">Pendiente</span>';

            return `
                <tr class="row-top">
                    <td rowspan="2" class="cell-merged p-3">
                        <span class="badge bg-dark">${c.folio}</span>
                        <span class="badge bg-info-subtle text-dark border ms-1">${c.figura}</span>
                        <div class="fw-bold mt-1">${c.full_name}</div>
                        <div class="small text-muted font-monospace">${c.tipo_clave}: ${c.clave_id}</div>
                        <div class="small text-primary fw-semibold mt-1">${c.interview_date} • ${c.start_time.slice(0,5)} - ${c.end_time.slice(0,5)} • ${c.pair_name}</div>
                    </td>
                    <td><span class="badge bg-primary-subtle text-primary me-1">E1</span> <strong>${c.e1_name}</strong><div class="small text-muted">${c.e1_role}</div></td>
                    <td class="text-center small">${e1Score}</td>
                    <td class="text-center small">${c.eval1 && c.eval1.file_name ? c.eval1.file_name : '<span class="badge bg-light text-secondary border">Sin subir</span>'}</td>
                </tr>
                <tr>
                    <td><span class="badge bg-secondary-subtle text-dark me-1">E2</span> <strong>${c.e2_name}</strong><div class="small text-muted">${c.e2_role}</div></td>
                    <td class="text-center small">${e2Score}</td>
                    <td class="text-center small">${c.eval2 && c.eval2.file_name ? c.eval2.file_name : '<span class="badge bg-light text-secondary border">Sin subir</span>'}</td>
                </tr>
            `;
        }).join('');
    }

    document.addEventListener('DOMContentLoaded', loadAdminGrid);
    onchange="this.checked ? allowedStatuses.add(${JSON.stringify(st)}) : allowedStatuses.delete(${JSON.stringify(st)})"
</script>
</body>
</html>