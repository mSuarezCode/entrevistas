<?php

namespace App\Controllers\Admin;

use App\Controllers\BaseController;
use CodeIgniter\Shield\Entities\User;

class TeamController extends BaseController
{
    public function saveInterviewer()
    {
        $db       = \Config\Database::connect();
        $id       = $this->request->getPost('id');
        $fullName = trim((string) $this->request->getPost('full_name'));
        $jobTitle = trim((string) $this->request->getPost('job_title'));
        $username = strtolower(trim((string) $this->request->getPost('username')));
        $password = (string) $this->request->getPost('password');
        $active   = (int) $this->request->getPost('active', FILTER_SANITIZE_NUMBER_INT);

        if ($fullName === '' || $jobTitle === '') {
            return $this->response->setStatusCode(422)->setJSON([
                'status'  => 'error',
                'message' => 'Nombre completo y puesto son obligatorios.',
            ]);
        }

        if ($id) {
            $db->table('interviewers')->where('id', (int) $id)->update([
                'full_name'  => $fullName,
                'job_title'  => $jobTitle,
                'active'     => $active,
                'updated_at' => date('Y-m-d H:i:s'),
            ]);

            return $this->response->setJSON(['status' => 'ok', 'message' => 'Entrevistador actualizado.']);
        }

        // Alta nueva: crear cuenta en Shield automáticamente
        if ($username === '') {
            return $this->response->setStatusCode(422)->setJSON([
                'status'  => 'error',
                'message' => 'El usuario de acceso es obligatorio.',
            ]);
        }

        $users = auth()->getProvider();
        $user  = new User([
            'username' => $username,
            'active'   => $active,
        ]);
        $users->save($user);

        $savedUser = $users->findById($users->getInsertID());
        $savedUser->setEmail($username . '@sice.local');
        $savedUser->setPassword($password !== '' ? $password : 'Eval1234!');
        $users->save($savedUser);
        $savedUser->addGroup('entrevistador');

        $db->table('interviewers')->insert([
            'user_id'    => $savedUser->id,
            'full_name'  => $fullName,
            'job_title'  => $jobTitle,
            'active'     => $active,
            'created_at' => date('Y-m-d H:i:s'),
        ]);

        return $this->response->setJSON(['status' => 'ok', 'message' => 'Entrevistador y cuenta Shield creados.']);
    }

    public function savePair()
    {
        $db       = \Config\Database::connect();
        $id       = $this->request->getPost('id');
        $pairName = trim((string) $this->request->getPost('pair_name'));
        $e1Id     = (int) $this->request->getPost('interviewer_1_id');
        $e2Id     = (int) $this->request->getPost('interviewer_2_id');

        if ($pairName === '' || ! $e1Id || ! $e2Id || $e1Id === $e2Id) {
            return $this->response->setStatusCode(422)->setJSON([
                'status'  => 'error',
                'message' => 'Selecciona un nombre de pareja y dos entrevistadores distintos.',
            ]);
        }

        // Validar que ninguno esté en otra pareja activa
        $conflictQuery = $db->table('evaluation_pairs')
            ->where('active', 1)
            ->groupStart()
                ->whereIn('interviewer_1_id', [$e1Id, $e2Id])
                ->orWhereIn('interviewer_2_id', [$e1Id, $e2Id])
            ->groupEnd();

        if ($id) {
            $conflictQuery->where('id !=', (int) $id);
        }

        if ($conflictQuery->countAllResults() > 0) {
            return $this->response->setStatusCode(422)->setJSON([
                'status'  => 'error',
                'message' => 'Uno de los entrevistadores ya pertenece a otra pareja activa.',
            ]);
        }

        if ($id) {
            $db->table('evaluation_pairs')->where('id', (int) $id)->update([
                'pair_name'        => $pairName,
                'interviewer_1_id' => $e1Id,
                'interviewer_2_id' => $e2Id,
                'updated_at'       => date('Y-m-d H:i:s'),
            ]);

            return $this->response->setJSON(['status' => 'ok', 'message' => 'Pareja actualizada.']);
        }

        $db->table('evaluation_pairs')->insert([
            'pair_name'        => $pairName,
            'interviewer_1_id' => $e1Id,
            'interviewer_2_id' => $e2Id,
            'active'           => 1,
            'created_at'       => date('Y-m-d H:i:s'),
        ]);

        return $this->response->setJSON(['status' => 'ok', 'message' => 'Pareja evaluadora conformada.']);
    }
}
