<?php

namespace App\Models;

use CodeIgniter\Model;

/**
 * Modelo para la tabla `journey_configs` (Configuración de nomenclatura, horarios, periodos y plantilla protegida).
 */
class JourneyConfigModel extends Model
{
    protected $table            = 'journey_configs';
    protected $primaryKey       = 'id';
    protected $useAutoIncrement = true;
    protected $returnType       = 'array';
    protected $useSoftDeletes   = false;
    protected $protectFields    = true;
    protected $allowedFields    = [
        'entidad',
        'junta',
        'junta_distrital',
        'distrito',
        'prefijo_distrito',
        'start_time',
        'end_time',
        'duration_minutes',
        'periods_json',
        'template_path',
        'template_password',
        'template_password_enc',
    ];

    protected $useTimestamps = true;
    protected $createdField  = 'created_at';
    protected $updatedField  = 'updated_at';
}