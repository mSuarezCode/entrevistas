<?php

namespace App\Models;

use CodeIgniter\Model;

/**
 * Modelo para la tabla `evaluation_pairs` (Parejas evaluadoras conformadas por E1 y E2).
 */
class EvaluationPairModel extends Model
{
    protected $table            = 'evaluation_pairs';
    protected $primaryKey       = 'id';
    protected $useAutoIncrement = true;
    protected $returnType       = 'array';
    protected $useSoftDeletes   = false;
    protected $protectFields    = true;
    protected $allowedFields    = [
        'pair_name',
        'interviewer1_id',
        'interviewer2_id',
        'active',
    ];

    protected $useTimestamps = true;
    protected $createdField  = 'created_at';
    protected $updatedField  = 'updated_at';
}