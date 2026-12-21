# PRD v2.0: Aplikasi Jam Masjid & Bingkai Foto Keluarga Digital (Dual-Profile)

> **Konteks Produk:** Platform komersial *Hybrid Online/Offline-First* berbasis web (`index.html` / PWA) yang mendukung 3 lini penjualan:
> 1. **BYOD (Bring Your Own Device):** APK/Web untuk Android TV & Google TV.
> 2. **Paket Ekonomis Plug & Play:** Android TV Stick (Kiosk Mode / Auto-Boot).
> 3. **Paket Pro / Heavy-Duty:** Single Board Computer (Orange Pi Zero 3 / Raspberry Pi) + Modul RTC DS3231.

---

## 1. Tujuan & Arsitektur Produk
- **Dual-Profile Engine (1 Aplikasi, 2 Pasar):**
  - **Mode Masjid:** Menampilkan identitas masjid, laporan kas, jadwal petugas Jumat, peringatan matikan HP, dan mengunci/menyembunyikan foto pribadi.
  - **Mode Rumah (Smart Home Digital Photo Frame):** Menyembunyikan fitur publik masjid dan mengalokasikan 75–85% area layar untuk galeri foto/video kenangan keluarga dengan jadwal sholat minimalis di sisi samping atau bawah.
  - **Peralihan Instan:** Bisa berpindah profil dalam satu klik melalui tombol pintas *joystick* (`L2 + R2`), browser HP, maupun penjadwalan otomatis (*Auto-Schedule Profile* berdasarkan hari/jam).
- **Hybrid Online / Offline-First:**
  - Berjalan 100% lokal (RTC perangkat, database jadwal sholat lokal, `localStorage`) saat tanpa internet.
  - Otomatis melakukan sinkronisasi waktu akurat (NTP), lokasi, dan opsi cuaca/radio streaming saat terhubung Wi-Fi/LAN.
- **Setup Awal Cepat (*First-Time Setup Wizard*):** Panduan langkah demi langkah saat pertama kali dijalankan (Pilih Bahasa $\rightarrow$ Pilih Mode Masjid/Rumah $\rightarrow$ Pilih Kota/Lokasi $\rightarrow$ Atur PIN $\rightarrow$ Tampilkan QR Code HP) agar siap pakai dalam 2 menit.

---

## 2. Inisialisasi Sistem, Booting & Kontrol Ganda (Hardware + Remote HP)

### A. Hardware & Auto-Boot
- **Fullscreen & Auto-Start:** Otomatis masuk layar penuh (*fullscreen*) tanpa bilah OS saat perangkat dinyalakan, serta otomatis pulih dari mati listrik (*auto-boot*) dengan memulihkan seluruh pengaturan terakhir.
- **Watchdog & Self-Healing:** Skrip pengawas otomatis me-restart tampilan dalam `< 5 detik` jika terjadi *crash* atau *freeze*.
- **Diagnostik Sistem:** Menu *Info Sistem & Kesehatan Perangkat* menampilkan suhu CPU, sisa memori USB, IP Wi-Fi aktif, status NTP, dan *uptime*.
- **Update Offline:** Mendeteksi file pembaruan (`update.zip` / folder pembaruan) di flashdisk untuk *update* offline tanpa menghapus data dan foto.

### B. Kontrol 1: USB Joystick (Gamepad) & Remote TV
- **Plug & Play + Hot-Plug:** Deteksi otomatis pemetaan D-Pad dan tombol aksi (`START/MENU`, `A/OK`, `B/BACK`, `L1+R1` ganti tema, `L2+R2` ganti profil). Tetap berjalan normal jika joystick dicabut lalu dicolok ulang.
- **Fast-Scroll & Auto-Close:** Menahan arah Kiri/Kanan `> 1 detik` mempercepat perubahan angka; menu otomatis tertutup jika idle 60 detik.
- **On-Screen Keyboard & Kalibrasi:** Papan ketik virtual untuk mengetik dengan D-Pad, serta menu *Kalibrasi Tombol Joystick* interaktif untuk menyesuaikan merek gamepad berbeda.
- **Keamanan PIN Joystick:** Mendukung kombinasi 4 tombol arah *joystick* (seperti kode *cheat* konsol) sebelum membuka pengaturan.

### C. Kontrol 2: Web Remote & Dashboard Admin via Wi-Fi Lokal (HP)
- **Local HTTP Server & Auto-Hotspot:** Aplikasi otomatis menjalankan server web lokal. Jika tidak ada router Wi-Fi, perangkat memancarkan Hotspot mandiri (misal: `Jam_Masjid_Admin`).
- **Akses QR Code Tanpa Instal Aplikasi:** Layar TV menampilkan QR Code + IP lokal (`http://192.168.1.10:8080`). Dipindai dari HP langsung membuka Dashboard Admin di browser.
- **Edit Real-Time & Sync Ganda:** Perubahan teks berjalan, kas masjid, petugas Jumat, slide media, dan audio murottal langsung tampil di TV `< 1 detik`. Perubahan dari *joystick* dan HP selalu tersinkronisasi tanpa bentrok.
- **Virtual Joystick & Darurat:** Tab remote sentuh di HP dengan fungsi identik *joystick* fisik, tombol *Pengumuman Kilat/Darurat* layar penuh, serta tombol *Simulasi Adzan/Iqomah* & *Test Audio*.
- **Keamanan & GPS HP:** Proteksi PIN/Password Admin, plus tombol **"Gunakan Lokasi GPS HP"** untuk menyinkronkan koordinat kota saat perangkat dibawa bepergian/mudik.

---

## 3. Tampilan Utama, Jadwal Sholat & Transisi Ibadah

### A. Informasi Waktu & Kalender
- **Standby Utama:** Jam digital besar, tanggal Masehi, tanggal Hijriah (dengan koreksi $\pm 1$ / $\pm 2$ hari), nama masjid/keluarga, dan jadwal 5 waktu + Syuruq.
- **Countdown & Pergantian Hari:** Otomatis mengkalkulasi ulang pukul `00:00`. Menampilkan kotak *countdown* saat waktu sholat `< 60 menit`.
- **Kondisi Khusus Kalender:**
  - **Hari Jumat:** Label `Dzuhur` berubah menjadi `JUM'AT` lengkap dengan kotak petugas Jumat (Khatib, Imam, Muadzin, Bilal + tema khutbah) yang tampil sejak Kamis sore hingga Jumat siang.
  - **Bulan Ramadhan:** Otomatis menambahkan kolom `IMSAK` dan hitung mundur berbuka puasa (Maghrib).
  - **Hari Besar Islam:** Banner ucapan otomatis (Idul Fitri, Idul Adha, Tahun Baru Hijriah, Maulid Nabi).
- **Waktu Syuruq & Dhuha:** Menampilkan pengingat waktu terlarang sholat sunnah dan *countdown* 15 menit menuju awal waktu Dhuha.
- **Koreksi Jadwal (Ikhtiyati):** Pilihan kota/kabupaten Indonesia otomatis memuat koordinat + koreksi manual per waktu sholat (`-5` hingga `+5` menit).

### B. Siklus Transisi Adzan $\rightarrow$ Iqomah $\rightarrow$ Shalat
1. **Masuk Waktu Sholat:** Bunyi *beep*/sirine (Mode Masjid) atau Audio Adzan Penuh khusus `adzan_subuh.mp3` vs `adzan_umum.mp3` (Mode Rumah).
2. **Fase Adzan:** Layar fokus `"SAATNYA ADZAN [NAMA SHOLAT]"` selama durasi jeda (misal 3 menit).
3. **Fase Iqomah:** Hitung mundur sesuai durasi spesifik per waktu sholat (misal Subuh 12 mnt, Maghrib 7 mnt). **10 detik terakhir** berbunyi *beep* pendek per detik.
4. **Fase Persiapan Shaf:** Pada `00:00`, *beep* panjang berbunyi dan layar menampilkan `"LURUSKAN DAN RAPATKAN SHAF — MATIKAN / SILENT HP"` selama 30 detik. *(Pada hari Jumat, melewati fase Iqomah standar dan langsung ke mode `"KHUTBAH JUMAT SEDANG BERLANGSUNG"`)*.
5. **Fase Shalat (Layar Hitam):** Otomatis meredup hitam penuh selama 10–15 menit, lalu kembali ke tampilan utama.

---

## 4. Fitur Khusus Mode Masjid (Konten & Keuangan)
- **Running Text & Media Slides:** Teks berjalan di bawah layar (bisa edit dari *on-screen keyboard*, file `info.txt` flashdisk, atau HP) + deteksi otomatis folder `slides/` dan `videos/` dari flashdisk. Media otomatis dijeda saat waktu sholat tinggal 5 menit.
- **Laporan Kas Masjid:** Ringkasan Saldo Awal, Pemasukan, Pengeluaran, Saldo Akhir (hitung otomatis), dan tanggal pembaruan terakhir.

---

## 5. Fitur Khusus Mode Rumah (Smart Home Digital Photo Frame)
- **Galeri Foto & Video Premium:**
  - *Blurred background fill* otomatis untuk foto *portrait* (tanpa garis hitam kaku).
  - Efek gerak halus (*Ken Burns effect*) dan transisi *cross-fade*.
  - Label metadata EXIF (tanggal/lokasi foto) yang elegan.
  - *Batch upload* 20–50 foto dari HP dengan kompresi otomatis di latar belakang.
  - Dukungan **Folder Album** (`Lebaran_2025`, `Umroh`, dll.), mode *shuffle*, Favorit / Pin Foto, dan pemutaran video pendek MP4/MOV (*mute* atau suara pelan).
- **Kirim Foto Cepat (Family Upload) & Moderasi:** QR Code terpisah bagi anggota keluarga untuk menyumbang foto, dilengkapi opsi *Persetujuan/Moderasi Admin* sebelum tayang.
- **Mode Tamu (Guest Privacy Mode):** Satu klik di HP untuk menyembunyikan album foto pribadi sementara saat ada tamu atau pengajian.
- **Sumber Media Tambahan:** Dukungan membaca koleksi foto langsung dari folder jaringan lokal (SMB/NAS) atau penyimpanan eksternal kedua, plus peringatan jika sisa penyimpanan `< 500 MB` dengan tombol *Optimasi & Bersihkan Cache*.
- **Pengingat Ibadah & Agenda Keluarga:**
  - Jadwal puasa Senin–Kamis, Ayyamul Bidh (13, 14, 15 Hijriah), Dzikir Pagi/Petang, dan Al-Kahfi Jumat.
  - Pengingat halus *Qiyamullail / Tahajud & Sahur* pada sepertiga malam terakhir + Alarm Bangun Sahur / Tahajud.
  - Kartu pengingat agenda keluarga (kajian rutin, milad, tagihan) dan Ayat & Hadits Harian setiap pergantian waktu sholat.

---

## 6. Audio Cerdas, Kustomisasi Layar & Aksesibilitas
- **Smart Volume & Audio Murottal:** Pengaturan volume 0–100%, *Smart Volume Schedule* (Subuh/Isya lebih lembut, misal 40%, Dzuhur/Ashar 80%), murottal MP3 otomatis sebelum adzan, dan *Radio Streaming Kajian/Murottal Online* (otomatis berhenti saat waktu sholat).
- **Tema, Wallpaper & Aksesibilitas:**
  - Pilihan tema (*Klasik Gelap*, *Hijau Zamrud*, *Minimalis Terang*) dan *custom wallpaper* dengan lapisan gelap (*overlay*).
  - **Mode Huruf Besar (Senior Mode):** Memperbesar font jam, jadwal, dan keterangan hingga 130% untuk lansia.
  - Informasi cuaca & suhu lokal opsional di sudut layar (saat terhubung internet).
- **Proteksi Layar & Hemat Energi:**
  - *Auto-dimming* malam hari (Isya–Subuh) di Mode Masjid.
  - *Sleep Timer / Night Clock Mode* (layar hitam dengan angka jam merah redup pada pukul 22:30–03:30 di Mode Rumah; menyala jika tombol *joystick* atau HP disentuh).
  - **Pixel-Shift Anti Burn-In:** Menggeser posisi elemen statis beberapa piksel secara berkala untuk melindungi panel TV OLED/LED.

---

## 7. Keamanan Data, Backup & Restore
- **Backup & Restore Fleksibel:** Ekspor/impor file `backup_masjid.json` (langsung ke USB atau unduh ke HP), serta *Full Backup* (Konfigurasi + Media) dengan fitur *Restore Selektif* (pengaturan saja atau foto saja).
- **Reset Pabrik Aman:** Reset ke pengaturan default dengan konfirmasi dua langkah.