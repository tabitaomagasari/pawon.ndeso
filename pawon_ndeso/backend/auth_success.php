<?php
require_once __DIR__ . '/config.php';

// Ambil data dari URL parameter
$username = $_GET['username'] ?? '';
$email = $_GET['email'] ?? '';

// Validasi - harus ada session user
if (!isset($_SESSION['user'])) {
  header("Location: ../front_end/login.html");
  exit;
}
?>
<!DOCTYPE html>
<html lang="id">
<head>
  <meta charset="UTF-8">
  <title>Login Berhasil...</title>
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
    .loading {
      text-align: center;
    }
    .spinner {
      width: 50px;
      height: 50px;
      border: 4px solid #333;
      border-top: 4px solid #f4c27a;
      border-radius: 50%;
      animation: spin 1s linear infinite;
      margin: 0 auto 1rem;
    }
    @keyframes spin {
      0% { transform: rotate(0deg); }
      100% { transform: rotate(360deg); }
    }
  </style>
</head>
<body>
  <div class="loading">
    <div class="spinner"></div>
    <p>Login berhasil! Mengalihkan...</p>
  </div>

  <script>
    // Set localStorage agar JavaScript di halaman lain bisa cek status login
    localStorage.setItem("login", "true");
    localStorage.setItem("currentUser", JSON.stringify({
      username: "<?= htmlspecialchars($username, ENT_QUOTES) ?>",
      email: "<?= htmlspecialchars($email, ENT_QUOTES) ?>"
    }));

    // Redirect ke halaman menu
    setTimeout(function() {
      window.location.href = "../front_end/menu.html";
    }, 500);
  </script>
</body>
</html>
