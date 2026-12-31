# PRD — Game Jigsaw Puzzle (HTML5)

## 1. Tujuan

Game jigsaw di browser dengan lukisan terkenal, 4 level (Beginner sampai Expert), dan papan skor lokal. Targetnya pemain santai di HP dan laptop. Rencananya dirilis dulu di itch.io, lalu dipertimbangkan untuk portal lain.

Syarat rilis: bisa dimainkan dari awal sampai selesai di laptop dan HP tanpa error, tampilannya rapi, dan loading tidak lambat.

## 2. Status saat ini

- `index.html`: dua bug fatal lama (game tidak bisa mulai dan kepingan kosong) sudah diperbaiki.
- **Folder siap unggah: `Rilis Itch/`** (27 file, 6,9 MB, hanya file yang dipakai game). Setiap kali `index.html`, gambar, atau font berubah, salin lagi ke sana.
- `release/`: versi lama yang gagal dijalankan. Tidak dipakai, dan hanya pengguna yang boleh menghapusnya.
- Papan skor hanya di `localStorage`, jadi hanya lokal dan bisa diubah pemain. Jangan dipromosikan sebagai papan skor online.
- Halaman awal memuat salinan gambar kecil (0,7 MB untuk semua lukisan), layar main memuat satu salinan sekitar 0,3–0,7 MB. File asli (26 MB) dan font statis (sekitar 22 MB) tidak dipakai game, jadi tidak perlu ikut dirilis.

## 3. Rencana kerja (satu tahap satu waktu)

Rincian Tahap 1, 4, dan 5 ada di `Prompt Claude Code Jigsaw.md`, dan Tahap 4a di `Prompt Tahap 4a.md`. Permintaan terakhir untuk Tahap 4b sampai 5 ditulis pengguna di chat pada 2026-12-30, dan hasilnya dicatat di `AGENTS.md` bagian 3. Desain Baru (pengganti Tahap 2 dan 3) ada di `Prompt Pasang Desain Baru.md`, `Prompt Bagian B.md`, dan `Prompt Bagian C.md`. Keputusan desain ada di `AGENTS.md` bagian 3.

| Tahap | Isi | Status |
|---|---|---|
| 1 | Perbaiki bug, tampilan belum diubah | selesai dikerjakan, sudah diuji pengguna di laptop dan mode HP browser, HP asli belum |
| Desain Baru A | Halaman awal, panel lukisan, tiga tema, salinan gambar | selesai dikerjakan, sudah diuji pengguna di laptop dan mode HP browser, HP asli belum |
| Desain Baru B | Layar main, menu Pause, jendela Reference, perbesar papan, layar selesai, gerak panel, tema bawaan White gallery, favicon | selesai dikerjakan 2026-12-29, sudah diuji pengguna di laptop (Zen) dan HP asli |
| Desain Baru C | Perbaikan setelah uji B: garis hitam di Zen, papan laptop lebih kecil, tray digulung ke bawah, nama tombol, jendela dan gambar Share, gerak panel | selesai dikerjakan 2026-12-29, sudah diuji pengguna di laptop (Zen) dan di ukuran HP lewat alat developer |
| 4a | Dua bahasa, Indonesia dan Inggris | selesai dikerjakan 2026-12-30, sudah diuji pengguna |
| 4b | Bayangan lukisan dan filter kepingan pinggir | selesai dikerjakan 2026-12-30, menunggu uji pengguna |
| 4c | Lanjutkan permainan | selesai dikerjakan 2026-12-30, menunggu uji pengguna |
| 4d | Suara saat kepingan pas dan saat puzzle selesai | selesai dikerjakan 2026-12-30, menunggu uji pengguna |
| 4e | Perbesar papan | sudah masuk Desain Baru B |
| 5 | Siap rilis | folder `Rilis Itch` selesai 2026-12-30, menunggu uji pengguna di unggahan pribadi. `CREDITS.md` dan `README.md` belum dibuat |

### Tambahan yang disetujui untuk Tahap 1

- Tray di bawah papan digeser menyamping di layar sentuh (diganti di Desain Baru C: digulung ke bawah).
- Kepingan yang dilepas di luar area papan tidak boleh hilang.
- Waktu tidak boleh berjalan dua kali lebih cepat setelah menekan tombol saat gambar masih dimuat.
- Percobaan salah dihitung sebagai langkah.
- Kepingan tray yang hanya disentuh tetap di urutannya, dan kepingan yang dikembalikan dari papan masuk ke urutannya sendiri.
- Usap ke bawah di HP tidak memuat ulang halaman saat bermain.
- `computeGrid`: kalau dua grid sama jauh dari target, pilih yang kepingannya lebih banyak.

### Catatan untuk tahap berikutnya

- **Desain Baru B:** ukuran yang diuji: 360x740, 440x956, 844x390, 768x1024, 960x600, 1280x720, 1366x768, 1852x986, juga 740x360, 810x1080, dan 1024x768. HP miring dikenali dari tinggi layar, bukan lebar.
- **Desain Baru C:** ukuran yang diuji: 360x740, 412x915, 440x956, 844x390, 768x1024, 960x600, 1366x768, dan 1852x986.
- **Tahap 4a:** ukuran yang diuji dalam dua bahasa: 360x740, 412x915, 844x390, 768x1024, 1366x768, 1852x986, juga 320x568, 360x640, 440x956, 740x360, 960x600, dan 1280x720.
- **Tahap 4b sampai 5:** ukuran yang diuji dalam dua bahasa dan tiga tema: 360x740, 412x915, 844x390, 768x1024, 1366x768, dan 1852x986, juga 320x568, 360x640, 440x956, 740x360, 960x600, 1280x720, dan jendela laptop yang pendek. Diuji di Chromium dan Zen, termasuk di dalam bingkai dengan atribut yang sama seperti itch.io. HP asli dan Safari belum.
- **`GAME_URL`:** masih kosong di `index.html`. Isi dengan alamat halaman itch.io setelah halamannya ada. Setelah itu tombol Facebook muncul dan alamatnya ikut di teks WhatsApp dan X.
- **Usul, belum disetujui:** tampilan saat puzzle disiapkan, dan tombol coba lagi kalau gambar gagal dimuat (dari Tahap 3 lama).
- **Nama game:** sampul memakai "Low Cortisol Puzzle", kode memakai "Jigsaw Puzzle Game". Tanyakan pengguna sebelum rilis umum.
- **`CREDITS.md` dan `README.md`:** ada di rencana awal Tahap 5, belum dibuat, dan tidak ikut di folder `Rilis Itch`. `README.md` memuat cara main dan catatan "dibuat dengan bantuan AI; ide, desain, dan pengujian oleh pemilik proyek". Label The Great Wave dan dua lukisan Monet belum pasti, tanyakan pengguna sebelum menulis kredit.
- **Mengunggah ke itch.io:** ZIP dibuat dari isi folder `Rilis Itch`, dengan `index.html` di paling atas, lewat klik kanan di File Explorer. Jangan memakai `Compress-Archive` di PowerShell: garis miring di nama filenya terbalik, sehingga file tidak ditemukan di server itch.io.
- **itch.io:** menu berbagi HP (Share picture) mungkin diblokir di sana, pilihan lain di jendela Share tetap bekerja, dan simpanan di iPhone bisa hilang setelah browser ditutup. Uji di unggahan pribadi sebelum rilis.

## 4. Di luar cakupan (jangan dikerjakan)
- Backend, akun pemain, atau papan skor online.
- Iklan dan integrasi SDK portal.
- Pembungkus aplikasi Android (Capacitor) — dipertimbangkan nanti.
- Mengubah gaya kode atau memecah `index.html` jadi banyak file, kecuali diminta.

## 5. Cara menguji (manual, oleh pengguna)
1. Di folder game, jalankan `python -m http.server 8000`.
2. Buka `http://localhost:8000` di Chrome.
3. Tekan F12, buka tab Console, pastikan tidak ada tulisan merah.
4. Pilih lukisan, pilih level, pastikan kepingan terlihat bergambar.
5. Seret beberapa kepingan ke tempatnya, pastikan menempel, lalu selesaikan puzzle.
6. Untuk tampilan HP: F12, klik ikon device (Ctrl+Shift+M), pilih ukuran HP, lalu ulangi langkah 4–5.
7. Untuk HP asli di Wi-Fi rumah yang sama: buka `http://<alamat IP laptop>:8000` di HP. Matikan server setelah selesai, karena siapa pun di Wi-Fi itu bisa membuka folder ini. Tombol Share picture tidak muncul dengan cara ini, karena browser hanya mengizinkannya di alamat `https`. Pilihan Share lainnya tetap bisa diuji.
