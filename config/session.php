<?php
// ============================================================
// SESIÓN PERSISTENTE (no se desconecta por inactividad)
// Incluir antes de session_start(). La sesión solo termina con "Salir".
// ============================================================

if (session_status() === PHP_SESSION_NONE) {
    $vida = 60 * 60 * 24 * 365;   // 1 año

    // Carpeta propia para las sesiones: en hosting compartido el garbage collector
    // de otros sitios borra los archivos del directorio por defecto a los ~24 min.
    $dir = __DIR__ . '/sessions';
    if (!is_dir($dir)) {
        @mkdir($dir, 0700, true);
    }
    if (is_dir($dir) && is_writable($dir)) {
        session_save_path($dir);
    }

    ini_set('session.gc_maxlifetime', (string)$vida);
    session_set_cookie_params([
        'lifetime' => $vida,
        'path'     => parse_url(BASE_URL, PHP_URL_PATH) ?: '/',
        'httponly' => true,
        'samesite' => 'Lax',
    ]);
}
