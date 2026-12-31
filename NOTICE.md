# Third-Party Notices - DUO

Daftar komponen pihak ketiga yang dipakai aplikasi DUO (Android). Tanggal: 2026-12-31.

## 1. Copyleft / ada kewajiban khusus

| Komponen | Versi | Lisensi | Kewajiban |
|---|---|---|---|
| PRoot (libproot.so, libloader.so) | sesuai build DUO | GPL-2.0-or-later | Program terpisah yang dijalankan lewat exec. Source PRoot yang dibundel disediakan di SOURCES.md. |
| talloc (di dalam PRoot) | sesuai build PRoot | LGPL-3.0-or-later | Ikut dalam paket source PRoot. |
| sora-editor (io.github.rosemoe:editor, editor-bom) | 0.23.7 | LGPL-2.1 | Library masuk ke DEX. Lihat SOURCES.md untuk cara memenuhi syarat relinking. |
| language-textmate (io.github.rosemoe) | 0.23.7 | LGPL-2.1 | Bagian dari sora-editor. |
| tm4e (di dalam language-textmate) | - | EPL-2.0 | Source untuk file EPL tersedia di upstream. |
| libVLC (org.videolan.android:libvlc-all) | 3.6.4 | LGPL-2.1-or-later | Library .so terpisah. Source versi sama tersedia di upstream. |
| desugar_jdk_libs_nio | 2.1.5 | GPL-2.0 with Classpath Exception | Exception mengizinkan aplikasi tertutup. |
| Ubuntu rootfs 24.04.5, Temurin JDK 21, toolchain NDK | - | campuran, termasuk GPL | Program terpisah yang dijalankan di terminal. Diunduh dari sumber resmi. |

## 2. Lisensi longgar (cukup cantumkan lisensi)

- Apache-2.0: AndroidX, Jetpack Compose, Material 3, Media3, Kotlin, kotlinx.coroutines, kotlinx.serialization, OkHttp, Okio, Coil, Telephoto, ARSCLib, Zip4j, Apache Commons Compress, apksig, libsu, Shizuku API/provider, ARSCLib, baksmali/smali, terminal-emulator dan terminal-view (pengecualian lisensi Termux), Gson, joni, jcodings.
- MIT / BSD: Shizuku, PDFium (beserta komponen di dalamnya, lihat assets/licenses/pdfium), Zstd-jni, Oniguruma, joni, jcodings, font Hack, CMake, Ninja.
- OFL-1.1: JetBrains Mono, Source Code Pro.
- Public domain / 0BSD: XZ for Java, Unlicense (kotlinx related bila ada).

## 3. Syarat khusus

- UnRAR (app/src/main/cpp/unrar): bukan GPL. Tidak boleh dipakai membuat kompresor RAR. Paragraf syarat UnRAR wajib disertakan.

## 4. Belum diverifikasi

- Lisensi tiap grammar dan tema di assets/textmate.
- Asal file termux-shared-LICENSE.md.
- Asal ikon, gambar, dan testkey.
- Apakah AAR libVLC membawa modul GPL.
