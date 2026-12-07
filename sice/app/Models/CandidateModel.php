<?php

namespace App\Models;

use CodeIgniter\Model;

/**
 * Modelo para la tabla `candidates` (Aspirantes agendados y estado de asistencia/entrevista).
 */
class CandidateModel extends Model
{
    protected $table            = 'candidates';
    protected $primaryKey       = 'id';
    protected $useAutoIncrement = true;
    protected $returnType       = 'array';
    protected $useSoftDeletes   = false;
    protected $protectFields    = true;
    protected $allowedFields    = [
        'interview_date',
        'folio',
        'clave_id',
        'tipo_clave',
        'full_name',
        'figura',
        'estatus_padron',
        'start_time',
        'end_time',
        'pair_id',
        'status',
        'arrival_time',
    ];

    protected $useTimestamps = true;
    protected $createdField  = 'created_at';
    protected $updatedField  = 'updated_at';
}