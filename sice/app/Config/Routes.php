<?php

use CodeIgniter\Router\RouteCollection;

/** @var RouteCollection $routes */

// Rutas de autenticación de CodeIgniter Shield (/login, /logout, /register)
service('auth')->routes($routes);

// Redirección inteligente según rol tras iniciar sesión
$routes->get('/', 'HomeController::index', ['filter' => 'session']);

// 1. MÓDULO ADMINISTRADOR
$routes->group('admin', ['filter' => 'group:admin'], static function ($routes) {
    $routes->get('/', 'Admin\DashboardController::index');
    $routes->get('data', 'Admin\DashboardController::getGridData'); // AJAX JSON

    // Entrevistadores y Parejas
    $routes->post('interviewers/save', 'Admin\TeamController::saveInterviewer');
    $routes->post('pairs/save', 'Admin\TeamController::savePair');
    $routes->post('pairs/toggle/(:num)', 'Admin\TeamController::togglePair/$1');

    // Importación de Padrón, Plantilla y Agenda
    $routes->post('schedule/import-padron', 'Admin\ScheduleController::importAndGenerate');
    $routes->post('schedule/upload-template', 'Admin\ScheduleController::uploadTemplate');

    // Contingencias
    $routes->get('contingency/available-pairs/(:num)', 'Admin\ContingencyController::availablePairs/$1');
    $routes->post('contingency/reassign', 'Admin\ContingencyController::reassign');

    // Recolección Final (Concentrado + ZIP)
    $routes->get('collection/concentrado', 'Admin\CollectionController::downloadConcentrado');
    $routes->get('collection/zip', 'Admin\CollectionController::downloadZip');
});

// 2. MÓDULO ENCARGADO DE GUÍA
$routes->group('guia', ['filter' => 'group:guia,admin'], static function ($routes) {
    $routes->get('/', 'Guia\ReceptionController::index');
    $routes->get('list', 'Guia\ReceptionController::getCandidates'); // AJAX JSON
    $routes->post('status/(:num)', 'Guia\ReceptionController::updateStatus/$1');
});

// 3. MÓDULO ENTREVISTADOR
$routes->group('entrevistador', ['filter' => 'group:entrevistador'], static function ($routes) {
    $routes->get('/', 'Entrevistador\EvaluationController::index');
    $routes->get('my-candidates', 'Entrevistador\EvaluationController::getMyCandidates'); // AJAX JSON
    $routes->get('download-template/(:num)', 'Entrevistador\EvaluationController::downloadTemplate/$1');
    $routes->post('upload-evaluation/(:num)', 'Entrevistador\EvaluationController::uploadEvaluation/$1');
});