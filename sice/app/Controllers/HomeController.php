<?php

namespace App\Controllers;

use App\Controllers\BaseController;

class HomeController extends BaseController
{
    public function index()
    {
        $user = auth()->user();

        if ($user->inGroup('admin')) {
            return redirect()->to('/admin');
        }

        if ($user->inGroup('guia')) {
            return redirect()->to('/guia');
        }

        if ($user->inGroup('entrevistador')) {
            return redirect()->to('/entrevistador');
        }

        return redirect()->to('/login')->with('error', 'Usuario sin grupo asignado.');
    }
}