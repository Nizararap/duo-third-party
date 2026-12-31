# Sources for Copyleft Components

Bagian ini menjelaskan cara mendapatkan source komponen yang wajib tersedia. Source aplikasi DUO sendiri tidak dipublikasikan.

## PRoot dan talloc

Source PRoot yang dipakai build DUO ada di folder `sources/proot/`.
Versi build: `v5.1.107.77-2-g81b37778-dirty`. Lisensi: GPL-2.0-or-later. Talloc di dalamnya: LGPL-3.0-or-later.

Upstream: https://github.com/termux/proot

## sora-editor dan language-textmate

Paket: `io.github.rosemoe:editor-bom:0.23.7` (editor, language-textmate).

Upstream: https://github.com/Rosemoe/sora-editor (tag/commit sesuai versi 0.23.7)

DUO memakai library ini tanpa modifikasi source. Untuk memenuhi LGPL-2.1 (kemampuan mengganti library), source library versi yang sama tersedia di upstream, dan DUO tidak melarang reverse engineering untuk keperluan relinking.

## tm4e (di dalam language-textmate)

Upstream: https://github.com/eclipse-tm4e/tm4e (lisensi EPL-2.0)

## Ubuntu rootfs, Temurin JDK 21, toolchain NDK

Diunduh dari sumber resmi masing-masing dan dijalankan sebagai program terpisah di terminal. Tidak ada modifikasi source pada komponen tersebut.

## Catatan

- libVLC sudah dihapus dari DUO pada 2026-12-31, jadi tidak ada lagi kewajiban source libVLC.
- Kalau ada perubahan pada daftar dependency DUO, repo ini perlu diperbarui bersamaan.

## sora-editor relink kit (LGPL-2.1)

Kelas sora-editor (`editor` dan `language-textmate` 0.23.7) ada di DEX aplikasi DUO. Untuk memenuhi LGPL-2.1 bagian 6(a), tersedia relink kit publik di rilis `sora-relink-0.23.7`:
- `sora-editor-0.23.7-source.zip`: source Sora dan tm4e (EPL-2.0) persis versi tersebut.
- `duo-1.0-relink-base.apk`: object code DUO (DEX R8) tanpa kelas Sora/tm4e, resources, assets, manifest, native libs.
- `sora-relink-tools-0.23.7.zip`: skrip build DEX Sora dan relink APK, lisensi, README.
- `CHECKSUMS.txt`: SHA-256.

Pengguna boleh melakukan reverse engineering sebatas keperluan relink dengan Sora modifikasi. Petunjuk ada di `sora-relink/README.md`.
