# YouTube TV (Rust)

Klien YouTube TV ringan untuk desktop, ditulis ulang dari versi Electron ke Rust.

Aplikasi ini memakai WebView2 bawaan Windows, jadi tidak membawa Chromium sendiri seperti Electron. Hasilnya ukuran installer jauh lebih kecil, sementara tetap membuka antarmuka TV YouTube, mendukung casting DIAL, dan menyertakan adblock.

## Fitur

- Jendela native + WebView2
- User agent Cobalt agar YouTube memuat antarmuka leanback dan thumbnail tajam
- Adblock aktif secara default, termasuk banner Sponsored di halaman utama
- Server DIAL/SSDP untuk casting dari aplikasi YouTube di ponsel
- Picture-in-picture: tombol di bar kontrol pemutar, jendela bersih tanpa header, bisa digeser dan diubah ukurannya
- Saat kursor di atas jendela PiP, muncul tombol putar, jeda, maju, dan mundur
- Subtitle PiP bisa di atas taskbar atau di atas layar, dengan outline rapi dan latar belakang yang bisa dinyalakan atau dimatikan
- Pemutaran tetap jalan saat Alt+Tab
- Pengaturan: adblock, casting, nama perangkat, ingat ukuran jendela, posisi subtitle, latar subtitle
- Pintasan:
  - `Ctrl+S` pengaturan
  - `Ctrl+F` layar penuh
  - `Ctrl+A` tampilkan/sembunyikan kursor
  - `Ctrl+R` muat ulang
  - `Ctrl+Shift+P` picture-in-picture, hanya saat jendela YouTube TV sedang aktif

## Bangun dari sumber

Syarat:

- Windows 10/11 x64
- Rust stable
- Visual Studio Build Tools (MSVC)
- WebView2 Runtime (biasanya sudah ada bersama Microsoft Edge)

```powershell
cargo build --release
```

Binary ada di `target\release\youtube-tv.exe`.

Installer NSIS:

```powershell
cargo build --release
makensis installer.nsi
```

Hasilnya: `dist\YouTube TV Setup 3.0.1-rs.exe`

## Catatan

Ini klien tidak resmi. YouTube dan Google adalah merek dagang pemiliknya masing-masing.
