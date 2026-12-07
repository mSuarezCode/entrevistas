<?php

namespace App\Controllers\Admin;

use App\Controllers\BaseController;

class DashboardController extends BaseController
{
    public function index()
    {
        $db = \Config\Database::connect();

        $dates = $db->table('candidates')
            ->select('interview_date')
            ->distinct()
            ->orderBy('interview_date', 'ASC')
            ->get()
            ->getResultArray();

        $pairs = $db->table('evaluation_pairs')
            ->where('active', 1)
            ->get()
            ->getResultArray();
        return view('admin/dashboard', [
            'dates' => array_column($dates, 'interview_date'),
            'pairs' => $pairs,
            'user'  => auth()->user(),
        ]);
    }

    public function getGridData()
    {
        $db     = \Config\Database::connect();
        $date   = $this->request->getGet('date');
        $pairId = $this->request->getGet('pair_id');
        $search = trim((string) $this->request->getGet('search'));

        $builder = $db->table('candidates c')
            ->select('c.*, p.pair_name, p.interviewer_1_id, p.interviewer_2_id,
                      i1.full_name AS e1_name, i1.job_title AS e1_role,
                      i2.full_name AS e2_name, i2.job_title AS e2_role')
            ->join('evaluation_pairs p', 'p.id = c.pair_id')
            ->join('interviewers i1', 'i1.id = p.interviewer_1_id')
            ->join('interviewers i2', 'i2.id = p.interviewer_2_id');

        if ($date) {
            $builder->where('c.interview_date', $date);
        }
        if ($pairId && $pairId !== 'all') {
            $builder->where('c.pair_id', (int) $pairId);
        }
        if ($search !== '') {
            $builder->groupStart()
                ->like('c.folio', $search)
                ->orLike('c.full_name', $search)
                ->orLike('c.clave_id', $search)
                ->groupEnd();
        }

        $candidates = $builder->orderBy('c.start_time', 'ASC')
            ->orderBy('c.folio', 'ASC')
            ->get()
            ->getResultArray();

        // Adjuntar evaluaciones E1 y E2 de cada candidato
        $candIds = array_column($candidates, 'id');
        $evalMap = [];
        if (! empty($candIds)) {
            $evals = $db->table('evaluations')
                ->whereIn('candidate_id', $candIds)
                ->get()
                ->getResultArray();

            foreach ($evals as $ev) {
                $evalMap[$ev['candidate_id']][$ev['role_slot']] = $ev;
            }
        }

        foreach ($candidates as &$c) {
            $c['eval1'] = $evalMap[$c['id']][1] ?? null;
            $c['eval2'] = $evalMap[$c['id']][2] ?? null;
        }

        return $this->response->setJSON([
            'status' => 'ok',
            'data'   => $candidates,
        ]);
    }
}
