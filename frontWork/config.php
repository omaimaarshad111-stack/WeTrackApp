<?php
// config.php
require_once 'env_loader.php';
session_start();

// Security headers (CSP, etc.) applied for web requests
if (PHP_SAPI !== 'cli') {
    $csp = "default-src 'self' https:; " .
           "script-src 'self' 'unsafe-inline' https://unpkg.com; " .
           "style-src 'self' 'unsafe-inline' https://unpkg.com; " .
           "img-src 'self' data: https:; " .
           "connect-src 'self' https:; " .
           "font-src 'self' https: data:; " .
           "frame-ancestors 'none'; base-uri 'self'; form-action 'self'";

    header('Content-Security-Policy: ' . $csp);
    header('X-Content-Type-Options: nosniff');
    header('X-Frame-Options: DENY');
    header('Referrer-Policy: strict-origin-when-cross-origin');
}

// Environment configuration
define('ENVIRONMENT', 'development'); // Change to 'production' for live

// Database configuration
define('DB_HOST', getenv('DB_HOST') ?: 'localhost');
define('DB_USER', getenv('DB_USER') ?: 'root');
define('DB_PASS', getenv('DB_PASS') ?: '');
define('DB_NAME', getenv('DB_NAME') ?: 'bus_information');

// Security configuration
define('SESSION_TIMEOUT', 1800); // 30 minutes
define('API_RATE_LIMIT', 60); // Requests per minute
define('CORS_ALLOWED_ORIGINS', getenv('CORS_ORIGINS') ?: 'https://localhost:3000,https://yourdomain.com');

// JWT Secret (for API authentication)
define('JWT_SECRET', getenv('JWT_SECRET') ?: 'your-secret-key-here-change-in-production');

// Enforce HTTPS in production (redirect when appropriate).
// Allow local development (localhost / 127.0.0.1) and CLI.
if (PHP_SAPI !== 'cli') {
    $host = $_SERVER['HTTP_HOST'] ?? ($_SERVER['SERVER_NAME'] ?? '');
    $isLocalhost = preg_match('/^(localhost|127\\.0\\.0\\.1)(:\\d+)?$/', $host);

    // Detect HTTPS via standard server var or common proxy headers
    $isHttps = (!empty($_SERVER['HTTPS']) && strtolower($_SERVER['HTTPS']) !== 'off')
        || (!empty($_SERVER['HTTP_X_FORWARDED_PROTO']) && strtolower($_SERVER['HTTP_X_FORWARDED_PROTO']) === 'https')
        || (!empty($_SERVER['HTTP_X_FORWARDED_SSL']) && strtolower($_SERVER['HTTP_X_FORWARDED_SSL']) === 'on');

    if (ENVIRONMENT === 'production' && !$isHttps && !$isLocalhost) {
        $requestUri = $_SERVER['REQUEST_URI'] ?? '/';
        $redirect = 'https://' . $host . $requestUri;
        header('HTTP/1.1 301 Moved Permanently');
        header('Location: ' . $redirect);
        exit;
    }
}
?>