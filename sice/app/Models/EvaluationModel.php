<?php

namespace App\Models;

use CodeIgniter\Model;

/**
 * Modelo para la tabla `evaluations` (Archivos Excel subidos y calificaciones extraídas de E1 y E2).
 */
class EvaluationModel extends Model
{
    protected $table            = 'evaluations';
    protected $primaryKey       = 'id';
    protected $useAutoIncrement = true;
    protected $returnType       = 'array';
    protected $useSoftDeletes   = false;
    protected $protectFields    = true;
    protected $allowedFields    = [
        'candidate_id',
        'evaluator_slot',
        'interviewer_id',
        'downloaded_at',
        'uploaded_at',
        'score_se',
        'score_cae',
        'file_name',
        'file_path',
    ];

    protected $useTimestamps = true;
    protected $createdField  = 'created_at';
    protected $updatedField  = 'updated_at';
}