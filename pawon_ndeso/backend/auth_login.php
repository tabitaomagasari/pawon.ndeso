<?php
require_once __DIR__ . '/db.php';

$email = trim(strtolower($_POST['email'] ?? ''));
$pass = $_POST['password'] ?? '';

// Validasi input kosong
if ($email === '' || $pass === '') {
  $_SESSION['flash'] = "Email dan password harus diisi.";
  header("Location: ../front_end/login.html"); 
  exit;
}

$pdo = db();

// Kolom 'password' sesuai dengan database pawon_ndeso
$stmt = $pdo->prepare("SELECT id, username, email, password FROM users WHERE email=? LIMIT 1");
$stmt->execute([$email]);
$user = $stmt->fetch();

// Verifikasi password
if (!$user || !password_verify($pass, $user['password'])) {
  $_SESSION['flash'] = "Email atau password salah.";
  header("Location: ../front_end/login.html"); 
  exit;
}

// Simpan user ke session PHP
$_SESSION['user'] = [
  'id' => (int)$user['id'],
  'username' => $user['username'],
  'email' => $user['email']
];

// Redirect ke halaman perantara yang akan set localStorage
header("Location: auth_success.php?username=" . urlencode($user['username']) . "&email=" . urlencode($user['email']));
exit;
