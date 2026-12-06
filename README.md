# Antigravity Theme · Edisi Indonesia

[![Pengujian Windows](https://github.com/stenlysayd/antigravity-theme/actions/workflows/windows.yml/badge.svg)](https://github.com/stenlysayd/antigravity-theme/actions/workflows/windows.yml)

Ubah tampilan Antigravity Desktop lewat **Tema Kustom** di sidebar. Pilih latar animasi, atur warna dan gaya kotak input, lalu sesuaikan sapaan, avatar, animasi pembuka, dan suara saat tugas selesai. Studio tema dan menu pemasangan Windows tersedia dalam bahasa Indonesia. Bahasa aplikasi utama tetap mengikuti Antigravity.

**[Unduh paket Windows x64](https://github.com/stenlysayd/antigravity-theme/releases/latest/download/Antigravity-Theme-Windows-x64.zip)** · [Semua rilis](https://github.com/stenlysayd/antigravity-theme/releases) · [Pasang dari kode sumber](#pasang-dari-kode-sumber) · [Hapus pemasangan](#hapus-pemasangan)

Lima tema bawaan tersedia, yaitu **Gemini-chan Live**, **Furina Live**, **WLOP Cosmic**, **Midnight Obsidian**, dan **Kyoto Matcha Light**.

![Demo dari proyek asal. Bahasa dan tampilan dapat berbeda pada edisi Indonesia.](docs/demo.webp)

*Demo dari proyek asal. Beberapa label berbeda pada edisi Indonesia.*

## Sebelum memasang

- Gunakan Antigravity Desktop di Windows x64. Buka aplikasi setidaknya sekali dengan akun Windows yang akan memakai tema. Simpan pekerjaan lalu tutup seluruh jendela Antigravity.
- Jika sudah memakai versi lain dari mod ini, cadangkan `theme_config.json` dan `themes/user_media/` jika ada. Jalankan uninstall dari folder lama terlebih dahulu agar dua daemon tidak berjalan bersamaan.
- Mod komunitas ini menjalankan program latar belakang (daemon) dan memuat CSS serta JavaScript lewat Chrome DevTools Protocol (CDP). Berkas `app.asar` tetap utuh. CDP memberi akses luas ke halaman aplikasi. Gunakan kode yang dipercaya, pertahankan akses lokal, dan jangan teruskan port debugging ke jaringan.

## Pasang di Windows tanpa Rust

1. Unduh **Antigravity-Theme-Windows-x64.zip** lewat tautan di atas. Di halaman Releases, pilih berkas itu di bagian **Assets**. Arsip **Source code** memerlukan kompilasi.
2. Klik kanan ZIP → **Extract All**. Simpan di folder permanen yang bisa ditulis, misalnya `Documents\AntigravityTheme`. Jangan menjalankan langsung dari dalam ZIP. Jika ingin memeriksa integritas, jalankan `Get-FileHash .\Antigravity-Theme-Windows-x64.zip -Algorithm SHA256` di folder unduhan dan cocokkan dengan nilai di halaman rilis.
3. Buka folder hasil ekstraksi. Pastikan ada `agy-theme.bat`, folder `engine`, `themes`, serta dua program di `target\release`. Jalankan **agy-theme.bat** dengan akun Windows biasa.
4. Ketik **1**, tekan **Enter**, dan baca hasilnya. Pemasang menyiapkan tema, menambahkan `--remote-debugging-port=0` ke shortcut pengguna yang mengarah ke `Antigravity.exe`, lalu menjalankan daemon. Saat masuk Windows berikutnya, Task Scheduler menjalankan tugas `AntigravityCustomTheme`. Jika pendaftaran tugas gagal, pemasang mencoba shortcut Startup.
5. Buka kembali Antigravity **melalui shortcut yang sudah diperbarui**. Buka proyek dan masuk ke halaman percakapan. Tunggu beberapa detik.
6. Klik **Tema Kustom** di sidebar, tepat di bawah **Plugins** pada UI terbaru, untuk membuka Studio. Pilih preset, misalnya **Gemini-chan Live**, lalu periksa latarnya. Untuk mengganti sapaan, ubah daftar sapaan dan klik **Simpan Sapaan**.
7. Kembali ke menu pemasang. Pilih **3** untuk melihat status daemon dan **4** untuk memeriksa aplikasi. Cari `[verify] PASS`, `themeActive: true` dan nama preset pada `activeTheme`. Tombol sidebar bisa tidak terdeteksi di halaman pengaturan. Periksa juga dari halaman percakapan. Pilih **0** untuk menutup menu. Daemon tetap berjalan.

Jangan memindahkan folder sesudah pemasangan karena startup mengacu ke lokasinya. Jika perlu pindah, hapus pemasangan dahulu lalu pasang lagi dari lokasi baru.

## Tampilan Percakapan

Buka **Tema Kustom → Tampilan Percakapan**. Pilih **Lembut**, **Kartu**, atau **Transparan** pada **Latar jawaban**. Font jawaban dan font kode punya pengaturan terpisah. Panel Review mengikuti aksen tema dan memberi warna terpisah pada baris diff yang ditambah atau dihapus.

Centang **Ikuti tema sistem** untuk berpindah antara preset terang dan gelap. Pasangan awalnya **Kyoto Matcha Light** dan **Midnight Obsidian**. Pilih pasanganmu sendiri lewat dua daftar preset. Memilih preset secara manual, termasuk lewat **Preset berikutnya**, mematikan mode Ikuti Sistem.

## Perintah PowerShell

Buka folder yang berisi `agy-theme.bat` di File Explorer, ketik `powershell` di bilah alamat, lalu tekan Enter. Pilih perintah sesuai kebutuhan.

| Perintah | Fungsi |
| --- | --- |
| `.\agy-theme.bat install` | Pasang dan aktifkan saat masuk Windows |
| `.\agy-theme.bat install --no-startup` | Pasang tanpa mendaftarkan startup baru |
| `.\agy-theme.bat themes` | Lihat preset |
| `.\agy-theme.bat status` | Periksa daemon dan port CDP |
| `.\agy-theme.bat verify` | Periksa halaman Antigravity yang terbuka |
| `.\agy-theme.bat stop` / `.\agy-theme.bat start` | Hentikan sementara atau jalankan kembali |
| `.\agy-theme.bat build` | Buat ulang skrip tema setelah mengedit aset atau kode antarmuka |
| `.\agy-theme.bat install --watch-themes` | Pantau perubahan tema selama pengembangan |

## Pasang dari kode sumber

Pasang [Git](https://git-scm.com/downloads/win), [Rust stable melalui rustup](https://rustup.rs/) dan [Visual Studio Build Tools](https://visualstudio.microsoft.com/visual-cpp-build-tools/) dengan **Desktop development with C++**, MSVC dan Windows SDK. Buka PowerShell baru. Kompilasi pertama membutuhkan internet untuk mengambil dependensi.

```powershell
git clone https://github.com/stenlysayd/antigravity-theme.git
cd antigravity-theme
cargo --version
cargo test --locked
cargo build --release --locked
.\agy-theme.bat install
```

Jika memakai **Code → Download ZIP**, ekstrak dan buka PowerShell di folder yang berisi `Cargo.toml`, lalu mulai dari `cargo --version`. Setelah instalasi, lanjutkan dari langkah 5 di atas. Menu **9** mengompilasi ulang Rust. Hentikan daemon sebelum mengganti program yang sedang berjalan.

### macOS dan Linux

Dukungan skrip berasal dari proyek asal dan belum diuji untuk rilis ini. Pasang Rust, Cargo dan linker sistem. Dari folder sumber jalankan `bash scripts/install-unix.sh install`. Skrip memakai LaunchAgent di macOS atau systemd pengguna di Linux. Tutup Antigravity sepenuhnya lalu jalankan executable aplikasi dengan argumen `--remote-debugging-port=0`. Contoh di macOS jika nama aplikasi sesuai adalah `open -a Antigravity --args --remote-debugging-port=0`. Di Linux gunakan `antigravity --remote-debugging-port=0` jika executable itu ada di PATH. Periksa dengan `./target/release/agy-theme verify`. Untuk menghapus, jalankan `bash scripts/install-unix.sh uninstall` dan hapus argumen dari peluncur yang diubah manual.

## Jika tema belum muncul

| Gejala | Langkah pemeriksaan |
| --- | --- |
| Diminta memasang Cargo | Pastikan ZIP berasal dari Assets dan kedua EXE masih di `target\release`. Jika memakai kode sumber, ikuti langkah kompilasi. |
| `link.exe` tidak ditemukan | Lengkapi MSVC dan Windows SDK melalui Visual Studio Installer lalu buka terminal baru. |
| Daemon aktif tetapi CDP tidak ditemukan | Tutup semua proses Antigravity setelah menyimpan pekerjaan. Klik kanan shortcut → Properties → Shortcut. Pada **Target**, tambahkan spasi dan `--remote-debugging-port=0` setelah tanda kutip penutup lokasi EXE jika belum ada. Klik Apply dan buka lewat shortcut itu. Jika shortcut bersama tidak bisa diedit, buat shortcut pribadi ke EXE di Desktop. |
| Verifikasi berhasil tetapi tombol hilang | Buka percakapan dan tampilkan sidebar. Beberapa penanda antarmuka mengikuti label Inggris bawaan. Perubahan bahasa atau versi Antigravity dapat memengaruhi deteksi. |
| Tema berhenti setelah login | Periksa menu 3, lokasi folder, Task Scheduler atau `shell:startup`. Jalankan menu 1 lagi jika perlu. |
| Latar atau suara hilang | Pastikan folder aset tetap lengkap. Periksa `daemon.log` jika tersedia. Samarkan jalur pribadi dan informasi sesi sebelum membagikan log. |

## Memperbarui

Cadangkan konfigurasi dan media pribadi. Untuk paket ZIP, jalankan menu **8** dari folder lama, ekstrak rilis baru ke folder tersendiri, salin kembali konfigurasi dan media pribadi, lalu ulangi pemasangan. Untuk checkout Git yang bersih, jalankan `.\agy-theme.bat stop`, `git pull --ff-only`, `cargo build --release --locked`, lalu `.\agy-theme.bat build` dan `.\agy-theme.bat install`. Buka ulang aplikasi dan periksa menu **4**.

## Hapus pemasangan

1. Jalankan menu **8** atau `.\agy-theme.bat uninstall` dari folder pemasangan. Perintah ini menghentikan daemon, menghapus startup mod dan mencoba memulihkan halaman yang terbuka.
2. Tutup Antigravity. Periksa shortcut Desktop, Start Menu dan taskbar yang digunakan. Hapus **hanya** argumen `--remote-debugging-port=0` yang ditambahkan untuk mod dari bagian **Target**. Pencopot tidak menghapus argumen ini otomatis. Pertahankan argumen lain yang sudah ada sebelumnya.
3. Buka kembali aplikasi dan pastikan tampilan bawaan kembali. Setelah mencadangkan konfigurasi dan media yang ingin disimpan, folder mod boleh dihapus.

## Cakupan pengujian

GitHub Actions menguji kode sumber dan ZIP Windows dari rilis terbaru di mesin sementara. Pengujian memeriksa pembuatan skrip tema, perubahan shortcut contoh, startup, proses daemon, dan pencopotan. Untuk memeriksa tampilan pada versi Antigravity yang kamu gunakan, jalankan menu **4** dan buka Studio dari sidebar.

## Kredit

Edisi Indonesia oleh [stenlysayd](https://github.com/stenlysayd), berdasarkan [Antigravity Custom Theme Mod — Tawa Rust Edition](https://github.com/furinamikuvn/antigravity-custom-theme-mod) oleh kontributor proyek asal. Terjemahan mencakup Studio, sapaan bawaan, layar pembuka, deskripsi preset dan menu Windows. Sebagian keluaran diagnostik masih berbahasa Inggris.

Kode mengikuti [lisensi MIT](LICENSE). Kredit karya visual, audio dan font tetap milik kreator masing-masing. Lihat [struktur preset](references/theme-schema.md) untuk pengembangan tema.
