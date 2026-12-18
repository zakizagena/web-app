# Check List IBADAH ANDA — Tahap 1

## Isi Tahap 1
- ✦ `index.html` mandiri (HTML + CSS + JS inline, tanpa build step, siap GitHub Pages).
- ✦ Login No Akun + PIN opsional, Ganti Akun, Edit Profil; tabel `users` dan sesi sama dengan Tilawah Tracking.
- ✦ Mode Cloud (Supabase REST) dan Mode Lokal otomatis. Preview Claude berjalan di mode Lokal.
- ✦ Model data kelompok dan item; paket awal terisi otomatis saat akun baru pertama masuk; tombol "Kembalikan paket awal".
- ✦ Check List: pemilih tanggal (mundur), progres total dan per kelompok, kartu kelompok bisa dilipat, +1/+10/+100/isi manual, lafaz Arab bisa dibuka, "Tandai semua", "Kosongkan hari ini", "+ Item", "+ Kelompok".
- ✦ Kelola: tambah, ubah, urutkan, sembunyikan/nonaktifkan, pindah kelompok, hapus dengan konfirmasi.
- ✦ Beranda versi dasar dan halaman Dashboard sementara (isi lengkap di Tahap 2).

## Langkah 1 — Jalankan SQL
1. Buka Supabase → proyek Anda → **SQL Editor** → **New query**.
2. Tempel seluruh isi `ibd_tables.sql`, klik **Run**. Aman dijalankan ulang.
3. Tabel baru: `ibd_groups`, `ibd_items`, `ibd_checks` (semua berisi `user_id`). Kebijakan akses sama dengan pola template (anon key, pemisahan data per akun di aplikasi).
4. Bila muncul error pada `references public.users(id)`, kemungkinan `users.id` bukan `uuid`. Beri tahu saya tipenya, SQL saya sesuaikan.

## Langkah 2 — Deploy
1. Unggah `index.html` ke repositori GitHub baru (mis. `check-list-ibadah`) lalu aktifkan GitHub Pages, atau ke folder baru di repo yang ada.
2. Buka tautannya, masuk dengan No Akun yang sama seperti Tilawah Tracking. Paket awal terisi otomatis saat pertama masuk.

## Asumsi yang saya ambil
- ✦ Hapus kelompok atau item menghapus juga **riwayat centangnya** (permanen, dijelaskan di dialog konfirmasi). Alternatif aman: **Sembunyikan** (kelompok) atau **Nonaktifkan** (item); riwayat tetap tersimpan.
- ✦ Persen penyelesaian = item selesai ÷ item aktif. Item hitungan selesai bila hitungan ≥ target.
- ✦ Tombol +10 muncul bila target ≥ 10, tombol +100 bila target ≥ 100.
- ✦ Satuan "Fadhilah/Motivasi Amal minimal 1" saya isi "materi", sisanya mengikuti tulisan Anda (tema, topik, dll.).
- ✦ Penanda paket awal tersimpan per perangkat. Bila seluruh kelompok sengaja dihapus lalu masuk dari perangkat baru, paket awal terisi lagi.
- ✦ Tanggal tidak bisa dipilih melewati hari ini. Koreksi Hijriah memakai pengaturan yang sama dengan Tilawah Tracking.
- ✦ Foto profil hanya ditampilkan bila sudah ada di tabel `users`; unggah foto tidak disertakan.

## Status lafaz paket awal
- ✅ Sudah dicek ke sumber: Hasbiyallahu (QS. At-Taubah: 129) dan istighfar (HR. Abu Dawud no. 1517).
- ✅ Lafaz baku, belum dicek lewat web: kalimat tauhid, tasbih, hauqalah, 4 kalimat mulia.
- 📝 Bertanda "perlu diverifikasi" di aplikasi: Sholawat.
- Mohon seluruh lafaz diperiksakan kepada ustadz.

## Cara menyatukan ke portal Teman IBADAH ANDA
Penyatuan final saya buatkan di Tahap 3 setelah kode lengkap. Garis besarnya:
1. **Hapus kerangka lama** di template: `<section id="v-ibadah">`, array `IBD`, fungsi `renderIbadah`, handler `#ibdList` / `#ibdReset`, dan CSS `.ibd-g`, `.ibd-i`, `.cb2`, `.lb2`. Class `.ibd-g` lama bentrok dengan `.ibd-g` baru.
2. **CSS:** salin blok dari komentar `BULLET CANTIK` hingga akhir `<style>`, ditambah `.dfield`, `.dbar`, `.dalt`, `.pastbn`, `.ibd-*`. Aturan umum (`.card`, `.btn`, `.bar`, `.seg`, `.sheet`) sudah ada di template.
3. **HTML:** ganti satu `<section class="view" id="v-ibadah">` dengan empat `<section class="view" id="ibd-v-home|list|kelola|dash">`, ditambah navigasi bawah Check List sendiri yang tampil hanya saat modul ini aktif.
4. **JS:** tempel IIFE sebelum `boot()`. Bagian infrastruktur yang sudah ada di template (`probe`, `makeRest`/`makeLocal`, `hij`, login, `enterUser`) dipakai ulang, bukan digandakan. Tabel lokal `ibd_*` ditambahkan ke `makeLocal` template.
5. **Beranda:** pada tile "Check List Ibadah", ganti `data-soon="Check List Ibadah"` menjadi `data-go="ibd"`; tambahkan di `goTab`/`goShortcut` cabang `ibd` yang membuka modul ini.
6. **SQL:** jalankan `ibd_tables.sql` bila belum.

## Tahap berikutnya
- **Tahap 2:** Beranda lengkap dan Dashboard (KPI, streak, grafik, peta panas).
- **Tahap 3:** laporan WhatsApp, Backup/Restore JSON, PWA, penautan Tilawah, perapian, panduan penyatuan final.
