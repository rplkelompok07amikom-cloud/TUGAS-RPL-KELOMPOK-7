KOPI BENU OFFICIAL - WEBSITE + DATABASE
========================================

TEKNOLOGI
- PHP 8.x
- MySQL / MariaDB
- HTML, CSS, JavaScript
- XAMPP (Apache + MySQL)
- SQLyog untuk mengelola database

CARA MENJALANKAN
1. Ekstrak folder kopi_benu_official ke C:\xampp\htdocs\
2. Buka XAMPP, aktifkan Apache dan MySQL.
3. Buka SQLyog, koneksikan ke MySQL lokal.
4. Buka file database.sql, jalankan seluruh query (Execute).
   Database dan tabel akan dibuat dengan nama: kopi_benu
5. Pastikan config.php menggunakan:
   host=localhost, db=kopi_benu, user=root, pass kosong.
   Sesuaikan jika MySQL kamu memakai password.
6. Buka browser: http://localhost/kopi_benu_official/
7. Buat akun pelanggan melalui menu Daftar.
8. Untuk membuat akun internal, buka sekali:
   http://localhost/kopi_benu_official/setup_admin.php
   Setelah muncul pesan berhasil, HAPUS file setup_admin.php.

AKUN DEMO INTERNAL
Admin  : admin@kopibenu.local  / admin123
Kasir  : kasir@kopibenu.local  / kasir123
Helper : helper@kopibenu.local / helper123

ALUR PENGGUNAAN
- Pelanggan daftar/login, pilih menu, masukkan keranjang, checkout.
- Pilih Take Away dan jadwal pengambilan atau Delivery dan alamat.
- Ongkir delivery contoh Rp7.000 (dapat diubah di checkout.php).
- Status pembayaran awal pending. Kasir mengubah menjadi paid setelah menerima/mengecek pembayaran.
- Kasir/helper memperbarui status pesanan: baru, diproses, siap, diantar, selesai.
- Admin mengelola produk, akun, stok, dan laporan.
- Member mendapatkan diskon berdasarkan level dan poin setiap transaksi.

LEVEL MEMBER
Basic 2%, Silver 5%, Gold 10%. Untuk contoh proyek, level dapat diubah melalui database.
Poin diperoleh 1 poin setiap kelipatan Rp10.000 dari total pesanan.

CATATAN PENTING
- Pembayaran QRIS/e-wallet/transfer pada versi tugas ini adalah pencatatan metode pembayaran, bukan payment gateway otomatis. Kasir perlu memverifikasi pembayaran.
- Foto produk menggunakan ilustrasi cangkir kopi berbasis CSS/emoji; kolom image sudah disediakan di database untuk pengembangan selanjutnya.
- Ongkir Rp7.000 merupakan nilai contoh, bukan tarif kurir nyata.
- Versi ini merupakan prototipe tugas kuliah. Untuk penggunaan publik, perlu HTTPS, validasi lanjutan, CSRF protection, pembatasan percobaan login, backup, dan integrasi payment gateway/kurir.
- Stok yang dikurangi pada saat checkout. Untuk operasional produksi, disarankan pengurangan stok dilakukan setelah pesanan dikonfirmasi.
