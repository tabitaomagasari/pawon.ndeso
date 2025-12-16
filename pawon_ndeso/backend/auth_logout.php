<?php
require_once __DIR__ . '/config.php';

// Hapus session PHP
unset($_SESSION['user']);
$_SESSION['cart'] = [];
?>
<!DOCTYPE html>
<html lang="id">
<head>
  <meta charset="UTF-8">
  <title>Logout...</title>
  <style>
    body {
      margin: 0;
      font-family: Poppins, system-ui;
      min-height: 100vh;
      display: flex;
      justify-content: center;
      align-items: center;
      background: #121212;
      color: #f1e6d6;
    }
  </style>
</head>
<body>
  <p>Logout berhasil...</p>

  <script>
    // Hapus localStorage
    localStorage.removeItem("login");
    localStorage.removeItem("currentUser");

    // Redirect ke halaman utama
    window.location.href = "../front_end/index.html";
  </script>
</body>
</html>
