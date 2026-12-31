# Sources for Copyleft Components

Bagian ini menjelaskan cara mendapatkan source komponen yang wajib tersedia. Source aplikasi DUO sendiri tidak dipublikasikan.

## PRoot dan talloc

Source PRoot yang dipakai build DUO ada di folder sources/proot/.
Versi build: v5.1.107.77-2-g81b37778-dirty. Lisensi: GPL-2.0-or-later. Talloc di dalamnya: LGPL-3.0-or-later.

Upstream: https://github.com/termux/proot

## sora-editor dan language-textmate

Paket: io.github.rosemoe:editor-bom:0.23.7 (editor, language-textmate).

Upstream: https://github.com/Rosemoe/sora-editor (tag/commit sesuai versi 0.23.7)

DUO memakai library ini tanpa modifikasi source. Untuk memenuhi LGPL-2.1 (kemampuan mengganti library), source library versi yang sama tersedia di upstream, dan DUO tidak melarang reverse engineering untuk keperluan relinking.

## tm4e (di dalam language-textmate)

Upstream: https://github.com/eclipse-tm4e/tm4e (lisensi EPL-2.0)

## libVLC

Paket: org.videolan.android:libvlc-all:3.6.4.

Upstream: https://code.videolan.org/videolan/vlc-android (tag 3.6.4)

## Ubuntu rootfs, Temurin JDK 21, toolchain NDK

Diunduh dari sumber resmi masing-masing dan dijalankan sebagai program terpisah di terminal. Tidak ada modifikasi source pada komponen tersebut.

## Catatan

Kalau ada perubahan pada daftar dependency DUO, repo ini perlu diperbarui bersamaan.
