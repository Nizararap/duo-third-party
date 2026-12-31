# DUO Sora Relink Kit - sora-editor 0.23.7

Kit ini memenuhi syarat LGPL-2.1 untuk `sora-editor` (`io.github.rosemoe:editor` dan
`language-textmate` 0.23.7) dan EPL-2.0 untuk `tm4e` (ada di dalam source
`language-textmate`), tanpa membuka source code aplikasi DUO.

Kamu bisa mengubah source Sora, membangunnya, lalu me-relink-nya kembali ke APK DUO.

## Isi kit

- `sora-editor-0.23.7-source.zip`: source lengkap sora-editor 0.23.7 apa adanya dari upstream
  (https://github.com/Rosemoe/sora-editor, tag `0.23.7`, commit `223e4febc8`), termasuk
  source `org.eclipse.tm4e` (EPL-2.0) di dalam `language-textmate`.
- `duo-1.0-relink-base.apk`: APK DUO 1.0 (release 20 MB, tanpa libVLC) dengan semua kelas
  `io.github.rosemoe.*` dan `org.eclipse.tm4e.*` sudah dibuang dari DEX (665 kelas dari
  `classes3.dex`). DEX aplikasi DUO tetap R8 obfuscate. Resources, assets, manifest, dan
  native libs tidak berubah. APK ini baru jalan setelah di-relink dengan DEX Sora.
- `build-sora-dex.sh`: kompilasi source Sora menjadi DEX.
- `relink.sh`: gabungkan DEX Sora ke base APK, align, lalu tanda tangani APK.
- `licenses/LGPL-2.1.txt`: lisensi sora-editor (LGPL-2.1).
- `licenses/EPL-2.0.txt`: lisensi tm4e (EPL-2.0).
- `CHECKSUMS.txt`: SHA-256 semua file rilis.

## Kebutuhan

- JDK 17 (`JAVA_HOME`)
- Android SDK (`ANDROID_HOME`) dengan `platforms;android-36` dan `build-tools;35.0.0`
- Python 3 (dipakai `relink.sh`)
- Linux/macOS atau WSL/Git Bash (skrip `.sh`)

## Cara pakai

1. Ekstrak source dan siapkan alat:
   ```sh
   unzip sora-editor-0.23.7-source.zip
   export JAVA_HOME=/path/ke/jdk-17
   export ANDROID_HOME=/path/ke/Android/Sdk
   ```
2. (Opsional) Ubah source Sora di `sora-editor-0.23.7/editor` atau
   `sora-editor-0.23.7/language-textmate`.
3. Build DEX Sora:
   ```sh
   ./build-sora-dex.sh
   ```
   Hasilnya di `out/sora-dex/classes*.dex`.
4. Relink ke APK:
   ```sh
   ./relink.sh
   ```
   Hasil: `Duo-1.0-relink.apk`. Kalau `relink.keystore` belum ada, skrip membuat kunci uji
   baru. Kamu juga bisa memakai kunci sendiri lewat `RELINK_KEYSTORE=/path/keystore`.
5. Install APK hasil relink. Karena ditandatangani dengan kunci berbeda, uninstall DUO lama
   dulu.

## Catatan

- Kit ini untuk perubahan kode Sora. Resource Android Sora tidak di-pack ulang; base memakai
  resource DUO.
- Aplikasi DUO tidak memuat pengecekan tanda tangan yang menghalangi APK relink.
- File `app/build.gradle.kts` DUO memakai R8 dengan `-keep class io.github.rosemoe.sora.** { *; }`
  dan `-keep class org.eclipse.tm4e.** { *; }`, jadi nama kelas Sora stabil dan tidak
  di-inline ke kelas DUO. DEX Sora hasil build punya nama kelas yang sama dan tidak bentrok
  dengan DEX DUO.
- Kamu boleh melakukan reverse engineering terhadap karya ini sebatas keperluan relink
  dengan versi Sora yang sudah dimodifikasi.
- Kit ini untuk rilis DUO dengan Sora 0.23.7. Simpan salinannya minimal 3 tahun.
