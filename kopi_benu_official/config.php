<?php
session_start();
$host = 'localhost'; $db = 'kopi_benu'; $user = 'root'; $pass = '';
try {
  $pdo = new PDO("mysql:host=$host;dbname=$db;charset=utf8mb4", $user, $pass, [
    PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC
  ]);
} catch(PDOException $e) {
  die('Koneksi database gagal. Pastikan database kopi_benu sudah diimpor dari database.sql. Detail: '.htmlspecialchars($e->getMessage()));
}
function e($v){ return htmlspecialchars((string)$v, ENT_QUOTES, 'UTF-8'); }
function rupiah($n){ return 'Rp '.number_format((float)$n,0,',','.'); }
function user(){ return $_SESSION['user'] ?? null; }
function require_login(){
 if(!user()){ header('Location: login.php'); exit; }
}
function require_role($roles){
 require_login();
 if(!in_array(user()['role'], (array)$roles, true)){ http_response_code(403); exit('Akses ditolak.'); }
}
function set_flash($m){ $_SESSION['flash']=$m; }
function flash(){
 if(!empty($_SESSION['flash'])){ echo '<div class="alert">'.e($_SESSION['flash']).'</div>'; unset($_SESSION['flash']); }
}
function member_discount($u){
 if(!$u || empty($u['is_member'])) return 0;
 return ($u['member_level']==='Gold') ? .10 : (($u['member_level']==='Silver') ? .05 : .02);
}
