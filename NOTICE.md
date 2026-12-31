# Third-Party Notices - DUO

Daftar komponen pihak ketiga yang dipakai aplikasi DUO (Android). Tanggal: 2026-12-31.

## 1. Copyleft / ada kewajiban khusus

| Komponen | Versi | Lisensi | Kewajiban |
|---|---|---|---|
| PRoot (libproot.so, libloader.so) | v5.1.107.77-2-g81b37778-dirty | GPL-2.0-or-later | Program terpisah. Source ada di `sources/proot/`. |
| talloc (di dalam PRoot) | ikut source PRoot | LGPL-3.0-or-later | Ada di `sources/proot/talloc/`. |
| sora-editor (io.github.rosemoe:editor, editor-bom) | 0.23.7 | LGPL-2.1 | Library masuk ke DEX. Source upstream + relink kit object code ada di rilis `sora-relink-0.23.7`. Lihat `SOURCES.md`. |
| language-textmate (io.github.rosemoe) | 0.23.7 | LGPL-2.1 | Bagian dari sora-editor. |
| tm4e (di dalam language-textmate) | - | EPL-2.0 | Source untuk file EPL tersedia di upstream. |
| Grammar Java di `assets/textmate/java` | dari redhat-developer/vscode-java | EPL-2.0 | Bagian dari grammar editor. Source tersedia di upstream. |
| desugar_jdk_libs_nio | 2.1.5 | GPL-2.0 with Classpath Exception | Exception mengizinkan aplikasi tertutup. |
| Ubuntu rootfs 24.04.5, Temurin JDK 21, toolchain NDK | - | campuran, termasuk GPL | Tidak dibundel di APK. Diunduh dari sumber resmi saat dibutuhkan dan dijalankan sebagai program terpisah. |

## 2. Lisensi longgar (cukup cantumkan lisensi)

- Apache-2.0: AndroidX, Jetpack Compose, Material 3, Media3, Kotlin, kotlinx.coroutines, kotlinx.serialization, OkHttp, Okio, Coil, Telephoto, ARSCLib, Zip4j, Apache Commons Compress, apksig, libsu, Shizuku API/provider, baksmali/smali, terminal-emulator dan terminal-view (pengecualian lisensi Termux), Gson, joni, jcodings, CMake, Ninja, Material Icons/Symbols, grammar Dockerfile (moby), testkey AOSP.
- MIT / BSD: PDFium (beserta komponen di dalamnya, lihat `assets/licenses/pdfium` di APK), Zstd-jni, Oniguruma, font Hack, grammar Dart (BSD-3-Clause).
- OFL-1.1: JetBrains Mono, Source Code Pro.
- Public domain / 0BSD: XZ for Java, Unlicense.

## 3. Syarat khusus

- UnRAR (`app/src/main/cpp/unrar`): bukan GPL. Tidak boleh dipakai membuat kompresor RAR. Teks lengkap ada di `app/src/main/cpp/unrar/license.txt` dan `licenses/unrar-LICENSE.txt`; paragraf syaratnya:

  UnRAR source code may be used in any software to handle
  RAR archives without limitations free of charge, but cannot be
  used to develop RAR (WinRAR) compatible archiver and to
  re-create RAR compression algorithm, which is proprietary.
  Distribution of modified UnRAR source code in separate form
  or as a part of other software is permitted, provided that
  full text of this paragraph, starting from "UnRAR source code"
  words, is included in license, or in documentation if license
  is not available, and in source code comments of resulting package.

## 4. Grammar dan tema editor (`app/src/main/assets/textmate`)

- Grammar dan tema berasal dari VS Code (Microsoft, MIT, teks lisensi di `assets/textmate/LICENSE-vscode.txt`), yang juga memuat grammar dari repo upstream.
- Grammar Kotlin: MIT (George Fraser, fwcd), lisensi di `assets/textmate/kotlin/LICENSE.txt`.
- Grammar upstream lain: sebagian besar MIT; Dart BSD-3-Clause; Dockerfile Apache-2.0 (moby); Java EPL-2.0 (redhat-developer/vscode-java). Nama repo upstream tercantum di field `information_for_contributors` tiap file grammar.
- Grammar Smali tidak mencantumkan sumber atau lisensi di file.

## 5. Catatan

- libVLC sudah dihapus dari DUO pada 2026-12-31 (fallback video sekarang memakai aplikasi lain).
- `termux-shared-LICENSE.md` dihapus dari `assets/licenses` pada 2026-12-31 karena library termux-shared tidak dipakai (tidak ada import `com.termux.shared`).
- Ikon UI memakai Material Icons/Symbols (Apache-2.0); ikon launcher dan splash dibuat untuk DUO. `assets/testkey.pk8` dan `assets/testkey.x509.pem` adalah kunci uji standar AOSP (Android Open Source Project, Apache-2.0).
- Layar Open Source Components di aplikasi DUO menautkan ke repo ini.
- Teks lisensi lengkap ada di dalam APK pada folder `assets/licenses`.
