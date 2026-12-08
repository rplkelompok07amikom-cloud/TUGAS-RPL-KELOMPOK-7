<?php
// Jalankan sekali setelah database.sql diimpor, lalu HAPUS file ini.
require 'config.php';
$accounts=[
 ['Admin Kopi Benu','admin@kopibenu.local','admin','admin123'],
 ['Kasir Kopi Benu','kasir@kopibenu.local','kasir','kasir123'],
 ['Helper Kopi Benu','helper@kopibenu.local','helper','helper123']
];
foreach($accounts as $a){
 $st=$pdo->prepare("SELECT id FROM users WHERE email=?");$st->execute([$a[1]]);
 if(!$st->fetch()){$pdo->prepare("INSERT INTO users(name,email,password,role) VALUES(?,?,?,?)")->execute([$a[0],$a[1],password_hash($a[3],PASSWORD_DEFAULT),$a[2]]);}
}
echo 'Akun demo berhasil dibuat. Segera hapus setup_admin.php setelah selesai.';
?>