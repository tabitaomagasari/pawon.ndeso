<?php
require_once __DIR__ . '/db.php';

$username = trim($_POST['username'] ?? '');
$email = trim(strtolower($_POST['email'] ?? ''));
$pass = $_POST['password'] ?? '';
$confirm = $_POST['confirm_password'] ?? '';

// Validasi input kosong
if ($username === '' || $email === '' || $pass === '' || $confirm === '') {
  $_SESSION['flash'] = "Semua field harus diisi.";
  header("Location: ../front_end/register.html"); 
  exit;
}

// Validasi password konfirmasi
if ($pass !== $confirm) {
  $_SESSION['flash'] = "Password & konfirmasi tidak sama.";
  header("Location: ../front_end/register.html"); 
  exit;
}

$pdo = db();

// Cek apakah email sudah terdaftar
$stmt = $pdo->prepare("SELECT id FROM users WHERE email=? LIMIT 1");
$stmt->execute([$email]);
if ($stmt->fetch()) {
  $_SESSION['flash'] = "Email sudah terdaftar. Silakan login.";
  header("Location: ../front_end/login.html"); 
  exit;
}

// Hash password dan simpan ke database
$hash = password_hash($pass, PASSWORD_BCRYPT);

// Kolom 'password' sesuai dengan database pawon_ndeso
$ins = $pdo->prepare("INSERT INTO users(username, email, password) VALUES(?,?,?)");
$ins->execute([$username, $email, $hash]);

$userId = (int)$pdo->lastInsertId();

// Simpan user ke session PHP
$_SESSION['user'] = [
  'id' => $userId,
  'username' => $username,
  'email' => $email
];

// Redirect ke halaman perantara yang akan set localStorage
header("Location: auth_success.php?username=" . urlencode($username) . "&email=" . urlencode($email));
exit;
