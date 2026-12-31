# AGENTS.md — Aturan kerja untuk proyek Game Jigsaw Puzzle

Baca file ini dan `PRD.md` sebelum mengubah apa pun. Aturan di sini lebih penting daripada kebiasaanmu.

## 1. Tentang proyek

- Game puzzle jigsaw yang jalan di browser. HTML5 murni: satu file `index.html` berisi HTML, CSS, dan JavaScript.
- Tanpa framework, tanpa build tool, tanpa paket npm baru.
- Aset: `Asset/Images/` (lukisan domain publik, file asli), `Asset/Images/small/` (salinan 600px untuk halaman awal), `Asset/Images/play/` (salinan maksimal 1600px untuk main), dan `Asset/Font/` (dipakai: Manrope dan Inter). Game hanya memakai salinan. File asli tidak boleh dihapus.
- **Folder siap unggah: `Rilis Itch/`.** Isinya hanya salinan file yang dipakai game: `index.html`, gambar `small` dan `play`, dua font, dan `OFL.txt` masing-masing. Setiap kali `index.html` atau salah satu file itu berubah, salin lagi ke sana. Folder `release/` berisi versi lama yang rusak: jangan dipakai dan jangan disentuh.
- Game HARUS dijalankan lewat server lokal, bukan klik dua kali file:
  - `python -m http.server 8000` di folder game, lalu buka `http://localhost:8000`.
  - Kalau dibuka lewat `file://`, canvas error "Tainted canvas" dan game tidak mulai. Itu bukan bug kode.
- Pengguna masih pemula. Jelaskan dengan Bahasa Indonesia yang sederhana, pendek, tanpa istilah teknis berlebihan, dan selalu akhiri dengan "yang harus kamu lakukan sekarang".

## 2. Aturan wajib

1. **Backup dulu.** Sebelum tiap tahap, salin `index.html` jadi `index backup sebelum tahap N.html`. Dokumen yang ikut diubah juga disalin dengan pola nama yang sama.
2. **Satu tahap satu waktu.** Kerjakan tahap yang diminta, lalu BERHENTI dan laporkan. Jangan lanjut ke tahap berikutnya sendiri.
3. **Ubah hanya yang diminta.** Jangan merapikan gaya kode, mengganti nama fungsi, menghapus kode lain, atau menyentuh file lain.
4. **Jangan install apa pun** (npm, pip, Playwright, browser tes, dsb). Disk C: pengguna hampir penuh. Semua file proyek dan cache harus di D:. Jangan membuat file besar.
5. **Jangan menghapus file apa pun.** Kalau ada yang sebaiknya dihapus, usulkan saja.
6. **Periksa kode sendiri setelah mengubah:**
   - tidak ada variabel `const`/`let` yang dipakai sebelum dideklarasikan;
   - tidak ada fungsi atau elemen yang dipanggil padahal tidak ada;
   - `index.html` masih valid (tag script, style, body tertutup).
7. **Jujur soal hasil.** Jangan menulis "sudah berfungsi" tanpa bukti. Kalau kamu tidak bisa menjalankan atau menguji, tulis "belum diuji" dan beri checklist uji manual untuk pengguna.
8. **Jangan menaruh** password, API key, atau data pribadi di kode.
9. **Jangan mengubah keputusan desain final** (bagian 3) tanpa bertanya.

## 3. Keputusan desain final (jangan diubah)

Desain yang disetujui ada di `Contoh Baru Jigsaw.html`, `Prompt Pasang Desain Baru.md`, `Prompt Bagian B.md`, dan `Prompt Bagian C.md` (yang terakhir menang kalau berbeda). Semuanya mengganti tema hijau Galeri Museum, `contoh-tahap-2.html`, serta bagian Tahap 2 dan Tahap 3 di `Prompt Claude Code Jigsaw.md` yang bertentangan. Contoh itu acuan tampilan dan cara pakai, bukan pengganti kode game: semua perbaikan Tahap 1 harus tetap ada. Bagian A (halaman awal, panel, tema), Bagian B (layar main, layar selesai), dan Bagian C (perbaikan setelah uji B: tray, Share, gerak panel) sudah terpasang, begitu juga Tahap 4a sampai 4d (dua bahasa, Bayangan dan Pinggir, lanjutkan permainan, suara).

- **Grid:** jumlah kolom/baris menyesuaikan rasio gambar supaya tiap kepingan hampir persegi (fungsi `computeGrid`). Kalau dua grid sama jauh dari target, pilih yang kepingannya lebih banyak. Papan mengikuti rasio asli gambar, tanpa crop.
- **Halaman awal:** lukisan tampil utuh dalam baris yang sama tinggi dan memenuhi lebar halaman (`splitRows`, `galleryRows`, `layoutGallery`). Setiap baris berisi minimal 2 lukisan, dan semua lukisan tidak pernah ditaruh dalam satu baris saja: di jendela yang pendek halaman lebih baik sedikit bergulir. Judul dan pelukis di bawah gambar. Kotak terakhir untuk foto sendiri. Judul pendek mengikuti contoh. Laptop: lebar isi maksimal 1440px, di tengah layar mendatar dan tegak. HP: jarak tepi 20px, halaman boleh sedikit bergulir.
- **Di dalam bingkai:** itch.io memakai `<iframe scrolling="no">`, jadi jendela di dalamnya tidak bisa digulir. Karena itu `<html>` diberi kelas `framed` kalau game berada di dalam bingkai, dan halaman awal bergulir di `body`. Layar lain punya guliran sendiri. Setiap perubahan halaman awal harus diuji juga di dalam bingkai seperti itu.
- **Panel lukisan:** pengganti halaman pilih level. Laptop dan tablet: di kiri, galeri menyempit dan tetap bisa ditekan, dan lukisannya tidak pernah lebih besar daripada saat panel tertutup. HP tegak dan miring: dari bawah, area gelap selalu menutup panel. Isi: lukisan dalam bingkai dengan garis potongan sesuai level, judul, pelukis, empat level dengan jumlah kepingan sebenarnya, tombol Play. Tombol Play harus langsung terlihat di semua ukuran.
- **Gerak panel dan galeri** (`homeShot`, `glide`, `glideHome`, `glideTimeAt`, `stopGlides`, `finishGlides`, `openPanel`, `closePanel`): yang dianimasikan hanya `transform` dan `opacity`, tata letak dihitung sekali di awal. Buka: galeri bergeser dulu (440 milidetik), lalu panel muncul utuh dengan memudar masuk dan bergeser 16px, tepat setelah tempatnya kosong. Tutup: panel memudar dulu, galeri menyusul. Saat terlihat, panel tidak pernah menyentuh judul atau lukisan, ukurannya tetap, dan isinya tidak terpotong (`clip-path` selalu `none`). Judul dan pelukis tiap lukisan bergerak sebagai satu bagian (`.cap`) tanpa berubah ukuran. `will-change` hanya selama gerakan. Klik cepat: gerakan lama dibatalkan, yang baru mulai dari posisi yang terlihat. Ganti lukisan saat panel terbuka tidak menggerakkan galeri. Di HP panel tetap naik dari bawah. Mati kalau perangkat memakai "kurangi gerakan".
- **Tema:** tiga tema dengan urutan White gallery (bawaan, `putih`), Wood table (`kayu`), dan Midnight blue (`biru`). Kode warnanya di blok `[data-theme=...]` di awal CSS `index.html`, sama dengan contoh. Pilihan disimpan di `localStorage` dengan kunci `jigsawTheme`. Mengganti tema tidak boleh mengulang permainan. Kontras teks minimal 4,5:1 di ketiga tema. Jangan membuat tampilan yang terasa seperti "desain AI generik".
- **Font:** Manrope untuk judul, Inter untuk teks dan angka (`tabular-nums`). Geist tidak dipakai lagi.
- **Layar main:**
  - Header satu baris: waktu dan langkah di kiri; Reference, Guide, Edges, dan Pause di kanan. Tiga tombol pertama hanya ikon di layar di bawah 600px dan di HP miring, ikon dan teks di layar lain. Header tetap satu baris di 360px, juga saat waktu lewat 60 menit dan langkah tiga angka. Ganti level, mengulang, papan skor, bahasa, tema, suara, dan keluar ("Quit to all paintings") ada di menu Pause. Kartu Pause menampilkan level dan waktu yang dibekukan. Ganti level, mengulang, dan keluar tetap bertanya dulu.
  - Papan sebesar mungkin, tanpa kotak di sekelilingnya, dengan sedikit ruang napas (HP: 93% lebar; layar 1200px ke atas: maksimal 86% tinggi dan 90% lebar dari ruang yang ada). Halaman tidak bergulir dan tidak melebar.
  - HP tegak dan tablet tegak: tray di bawah papan, selalu digulung ke bawah, 4 kepingan per baris di HP dan lebih banyak di tablet. Tidak ada kepingan yang terpotong di samping. Tinggi tray minimal 2,5 baris (1,5 baris kalau tinggi layar di bawah 700px) dan berakhir di setengah baris, sebagai tanda masih ada kepingan lain. Tray bertambah tinggi kalau ada ruang kosong. Laptop, tablet miring, dan HP miring: tray di kanan.
  - Kepingan di tray: kotak 64px, 88px di layar 1600px ke atas, dan 64 sampai 92px di HP tegak supaya 4 kepingan pas di lebar layar. Saat diangkat, kepingan sebesar di papan.
  - Jari di tray (`handleDragStart`, `liftPiece`, `handleDragMove`): usap ke atas atau ke bawah menggulung; tahan 0,18 detik (`HOLD_TIME`) atau tarik ke samping mengangkat kepingan. Kalau semua kepingan sudah terlihat, tarikan ke arah mana pun langsung mengangkat. Berlaku juga di HP miring dan tablet. Mouse langsung mengangkat. Lama menahan dihitung dari jam sentuhan, supaya usapan di HP lambat tidak dikira menahan. Ibu jari yang diam di tray tidak menghalangi jari lain. Menahan tidak membuka menu browser dan tidak memilih teks.
  - Petunjuk "Hold a piece to pick it up" (`#trayHint`) muncul sebentar di layar sentuh hanya kalau tray bisa digulung, dan tidak muncul lagi di permainan itu setelah kepingan pertama diangkat.
  - Bentuk kepingan mengikuti contoh. Kepingan yang belum terpasang diberi garis tepi tipis, yang hilang setelah terpasang.
  - Perbesar papan (`setBoardView`, `zoomBoardAt`): cubit dua jari di HP, roda mouse di laptop, geser bagian papan yang kosong untuk melihat sisi lain. Tombol "Reset zoom" muncul hanya saat papan diperbesar.
- **Bayangan dan Pinggir** (Inggris: Guide dan Edges; `setGuide`, `setEdgesOnly`, `checkEdges`): keduanya mati di setiap permainan baru dan setelah Lanjutkan, dan tidak mengubah skor, waktu, atau langkah.
  - Bayangan: lukisan samar 18% (`.board-guide`) di dalam papan, di belakang garis kotak dan kepingan, ikut membesar dan bergeser bersama papan.
  - Pinggir: tray hanya menampilkan kepingan bersisi lurus (kelas `edge`), lewat CSS, jadi urutan tray dan kepingan di papan tidak berubah. Mati sendiri dan tombolnya meredup kalau kepingan tepi di tray habis. Tombolnya disembunyikan kalau semua kepingan adalah tepi.
- **Lanjutkan permainan** (`saveGame`, `keepGame`, `savedGame`, `fillContinue`, `mayStart`): satu simpanan di `localStorage` dengan kunci `jigsawGame`.
  - Disimpan saat permainan dimulai, setiap kepingan dilepas, saat Pause, saat keluar, dan saat halaman ditutup atau disembunyikan. Dihapus setelah puzzle selesai.
  - `savedGame` memeriksa seluruh isinya. Simpanan yang rusak dianggap tidak ada, tanpa error. Kalau penyimpanan diblokir, game tetap jalan.
  - Tombol `#btnContinue` di halaman awal berisi judul lukisan dan jumlah kepingan terpasang: di bawah judul halaman, atau di sebelahnya mulai lebar 1200px. Permainan terbuka dalam keadaan Pause, dengan kepingan lepas di tempat dan urutan tumpukannya semula.
  - Memulai puzzle lain bertanya dulu sebelum menimpa simpanan. Teks dialog keluar menyebutkan apakah permainan tersimpan.
  - Foto sendiri tidak disimpan, dan tidak menimpa atau menghapus simpanan yang ada. Pemain diberi tahu sebelum keluar.
  - Kalau game dibuka di dua tab, tab lama tidak boleh menimpa kemajuan yang lebih baru (`ownSave`).
- **Suara** (`playSound`, `wakeSound`, `setSound`): dibuat dengan Web Audio, tanpa file. Satu nada pendek saat kepingan pas (`FIT_SOUND`), empat nada saat puzzle selesai (`FINISH_SOUND`). Awalnya menyala, tombolnya di menu Pause, pilihan disimpan dengan kunci `jigsawSound`. Perangkat suara baru dibuka saat tombol utama (`.btn-go`) ditekan, karena membukanya butuh waktu dan membuat gerak panel tersendat. Suara dijeda saat halaman disembunyikan. Suara yang gagal tidak boleh menghentikan permainan.
- **Jendela Reference:** lukisan utuh, bisa digeser, tidak keluar dari area main, permainan dan waktu tetap berjalan. Layar 1200px ke atas: di kiri papan (280 sampai 440px) dan papan menyesuaikan diri. Layar 1500px ke atas: terbuka sendiri, kecuali kalau permainan yang dilanjutkan punya kepingan lepas di kiri papan. Layar lebih kecil: awalnya tertutup, melayang di kanan atas.
- **Selesai:** lukisan dalam bingkai di bawah lampu galeri, tidak ditutup apa pun. Urutan: lampu, garis potongan memudar, lalu keterangan (judul, pelukis, waktu, "First finish" atau "New best time" atau waktu terbaik, level, jumlah kepingan, langkah, skor). Tombol: Next (lukisan berikutnya, level sama; setelah foto sendiri ke lukisan pertama), Play again, Share, All paintings. Semua tombol terlihat tanpa menggulung. Bintang, "Outstanding", dan "COMPLETE!" sudah dihapus.
- **Share** (`createShareImage`, `openShareDialog`, `sharePicture`): tombol Share membuka jendela berisi pratinjau dan pilihan. Gambarnya 1080x1350 mengikuti tema, teks terkecil 44px, judul panjang mengecil supaya tidak menabrak waktu.
  - **Share picture** hanya kalau perangkat bisa berbagi file. **WhatsApp** (`#25D366`, teks gelap) dan **X** (hitam, teks putih) membuka situsnya dengan teks terisi. **Facebook** (`#0866FF`, teks putih) hanya kalau `GAME_URL` terisi. **Save picture** selalu ada.
  - `GAME_URL` (dekat awal JavaScript) masih kosong. Pengguna mengisinya setelah halaman itch.io ada.
  - Menu berbagi yang diblokir tidak menampilkan error, pilihan lain tetap bekerja. Menutup menu bukan error. Satu tekanan, satu aksi.
- **Ukuran yang harus rapi:** game akan diunggah ke itch.io, jadi harus rapi di dalam bingkai 960x600 dan 1280x720, di layar penuh, dan di HP. Usap di tray, ke arah mana pun, tidak boleh membuat browser mundur dari permainan atau menggerakkan halaman, juga di dalam bingkai.
- **Level:** Beginner (target 9 keping), Intermediate (16), Advanced (36), Expert (64). Jumlah aktual mengikuti rasio gambar dan ditampilkan di panel lukisan.
- **Langkah:** tiap kepingan yang dilepas di papan dihitung satu langkah, benar atau salah.
- **Bahasa tampilan** (Tahap 4a, rinciannya di `Prompt Tahap 4a.md`): Indonesia dan Inggris.
  - **Semua teks ada di satu objek, `TEXT`** (awal JavaScript), dengan isi `en` dan `id` yang kuncinya harus sama persis. Fitur baru wajib menambah teksnya di sana, dalam dua bahasa. Jangan menulis teks langsung di HTML atau di fungsi lain.
  - Cara memakai: di HTML `data-text="kunci"` (isi elemen), `data-label="kunci"` (`aria-label`), `data-alt="kunci"` (`alt`). Di JavaScript `t('kunci', { n: 2 })`. Bentuk tunggal dan jamak dipisah tanda `|`. Teks yang belum ada di bahasa yang dipilih tampil dalam bahasa Inggris. Pakai `textContent` atau `textElement`, jangan `innerHTML`.
  - Teks yang dibuat JavaScript dan masih tampak saat bahasa diganti harus ikut diperbarui di `setLanguage`. Contohnya `fillPanel`, `fillPauseMenu`, `fillContinue`, dan `showMoves`.
  - Pertama kali dibuka: Indonesia kalau bahasa utama perangkat Indonesia, selain itu Inggris. Pilihan pemain disimpan di `localStorage` dengan kunci `jigsawLang` dan dipasang sebelum halaman digambar.
  - Tombolnya di halaman awal (sebelah tombol tema) dan di menu Pause, bertuliskan bahasa tujuan ("English" atau "Indonesia"), tanpa bendera. Mengganti bahasa hanya mengubah teks, permainan dan panel yang terbuka tetap.
  - Judul lukisan dan nama pelukis tidak diterjemahkan, kecuali foto sendiri (`ownPhoto`).
  - Judul halaman awal harus tetap satu baris bersama dua tombol di layar 360px ke atas, juga saat panel terbuka.

## 4. Cara melapor setelah tiap tahap

Tulis dalam urutan ini:
1. **Apa yang kamu ubah** (nama fungsi + nomor baris, 1–2 kalimat).
2. **Apa yang TIDAK kamu ubah.**
3. **Apa yang sudah diuji, dan apa yang belum.**
4. **Checklist uji manual** untuk pengguna (langkah bernomor, hasil yang diharapkan).
5. **Yang harus kamu lakukan sekarang.**
