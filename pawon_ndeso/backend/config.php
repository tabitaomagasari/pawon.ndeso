<?php
// Ubah sesuai DB kamu
define('DB_HOST', '127.0.0.1');
define('DB_NAME', 'pawon_ndeso');
define('DB_USER', 'root');
define('DB_PASS', '');
define('APP_NAME', 'Little Kitchen');

if (session_status() === PHP_SESSION_NONE) session_start();

// cart: [menu_item_id => qty]
if (!isset($_SESSION['cart'])) $_SESSION['cart'] = [];
