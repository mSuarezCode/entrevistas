<?php

namespace App\Database\Seeds;

use CodeIgniter\Database\Seeder;
use CodeIgniter\Shield\Entities\User;

class InitialUsersSeeder extends Seeder
{
    public function run()
    {
        $users = auth()->getProvider();
        $db    = \Config\Database::connect();

        // Limpiar registros previos para evitar duplicados al re-ejecutar
        $db->query('SET FOREIGN_KEY_CHECKS = 0');
        $db->table('evaluation_pairs')->truncate();
        $db->table('interviewers')->truncate();
        $db->table('auth_groups_users')->truncate();
        $db->table('auth_identities')->truncate();
        $db->table('users')->truncate();
        $db->table('journey_configs')->truncate();
        $db->query('SET FOREIGN_KEY_CHECKS = 1');

        // Helper para asegurar que Shield guarde email + password en auth_identities
        $createShieldUser = static function (string $username, string $email, string $password, string $group) use ($users) {
            $user = new User([
                'username' => $username,
                'active'   => 1,
            ]);
            $users->save($user);

            $savedUser = $users->findById($users->getInsertID());
            $savedUser->setEmail($email);
            $savedUser->setPassword($password);
            $users->save($savedUser);
            $savedUser->addGroup($group);

            return $savedUser;
        };

        // 1. Crear Usuario Administrador
        $createShieldUser('admin', 'admin@sice.local', 'Admin1234!', 'admin');

        // 2. Crear Usuario Encargado de Guía
        $createShieldUser('guia', 'guia@sice.local', 'Guia1234!', 'guia');

        // 3. Crear los 12 Entrevistadores reales vinculados a Shield
        $staff = [
            ['username' => 'christian.landis',   'name' => 'Lic. Christian Landis Rito',             'role' => 'Vocal Secretario de Junta Distrital'],
            ['username' => 'edith.molgado',      'name' => 'Lic. Edith Molgado Olivares',            'role' => 'Vocal Ejecutiva de Junta Distrital'],
            ['username' => 'nelson.chable',      'name' => 'Lic. Nelson Emmanuel Chable Castillo',   'role' => 'Vocal de Capacitación Electoral y Educación Cívica'],
            ['username' => 'jenner.mendoza',     'name' => 'Lic. Jenner Mendoza García',             'role' => 'E.D. Vocal de Organización Electoral'],
            ['username' => 'karla.pascacio',     'name' => 'Lic. Karla Leticia Pascacio Moreno',     'role' => 'Vocal del Registro Federal de Electores'],
            ['username' => 'rosario.hernandez',  'name' => 'Lic. Rosario Hernández Agundes',         'role' => 'Jefe de Proyectos'],
            ['username' => 'beatriz.rivera',     'name' => 'C. Beatriz Rivera Hernández',            'role' => 'Consejero/a Tab02-01'],
            ['username' => 'carolina.hernandez', 'name' => 'C. Carolina Hernández Jiménez',          'role' => 'Consejero/a Tab02-02'],
            ['username' => 'karla.cuervo',       'name' => 'C. Karla Elena Cuervo Salinas',          'role' => 'Consejero/a Tab02-03'],
            ['username' => 'jose.rodriguez',     'name' => 'C. José Manuel Rodríguez Ramos',         'role' => 'Consejero/a Tab02-04'],
            ['username' => 'victor.hernandez',   'name' => 'C. Víctor Antonio Hernández Ovando',     'role' => 'Consejero/a Tab02-05'],
            ['username' => 'edgar.diaz',         'name' => 'C. Edgar Díaz Olán',                     'role' => 'Consejero/a Tab02-06'],
        ];

        $interviewerIds = [];
        foreach ($staff as $person) {
            $savedUser = $createShieldUser(
                $person['username'],
                $person['username'] . '@sice.local',
                'Eval1234!',
                'entrevistador'
            );

            $db->table('interviewers')->insert([
                'user_id'    => $savedUser->id,
                'full_name'  => $person['name'],
                'job_title'  => $person['role'],
                'active'     => 1,
                'created_at' => date('Y-m-d H:i:s'),
            ]);
            $interviewerIds[] = $db->insertID();
        }

        // 4. Conformar las 6 Parejas Evaluadoras iniciales (Vocal/Jefe + Consejero/a)
        $pairsData = [
            ['pair_name' => 'Pareja A · Sala 1', 'interviewer_1_id' => $interviewerIds[0], 'interviewer_2_id' => $interviewerIds[6]],
            ['pair_name' => 'Pareja B · Sala 2', 'interviewer_1_id' => $interviewerIds[1], 'interviewer_2_id' => $interviewerIds[7]],
            ['pair_name' => 'Pareja C · Sala 3', 'interviewer_1_id' => $interviewerIds[2], 'interviewer_2_id' => $interviewerIds[8]],
            ['pair_name' => 'Pareja D · Sala 4', 'interviewer_1_id' => $interviewerIds[3], 'interviewer_2_id' => $interviewerIds[9]],
            ['pair_name' => 'Pareja E · Sala 5', 'interviewer_1_id' => $interviewerIds[4], 'interviewer_2_id' => $interviewerIds[10]],
            ['pair_name' => 'Pareja F · Sala 6', 'interviewer_1_id' => $interviewerIds[5], 'interviewer_2_id' => $interviewerIds[11]],
        ];

        foreach ($pairsData as $p) {
            $db->table('evaluation_pairs')->insert([
                'pair_name'        => $p['pair_name'],
                'interviewer_1_id' => $p['interviewer_1_id'],
                'interviewer_2_id' => $p['interviewer_2_id'],
                'active'           => 1,
                'created_at'       => date('Y-m-d H:i:s'),
            ]);
        }

        // 5. Configuración inicial de nomenclatura
        $db->table('journey_configs')->insert([
            'entidad'    => 'TAB',
            'junta'      => 'JDE02',
            'distrito'   => '02',
            'created_at' => date('Y-m-d H:i:s'),
        ]);
    }
}