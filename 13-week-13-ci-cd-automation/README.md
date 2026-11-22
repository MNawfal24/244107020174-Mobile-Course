# Week 13 - CI/CD dan Otomatisasi

**Nama:** Muhammad Nawfal Mawla Azhar \
**NIM:** 244107020174 \
**Kelas:** TI-3G

## Tujuan Pembelajaran

Setelah menyelesaikan codelab ini, mahasiswa mampu:

- menjelaskan alur CI/CD dari commit hingga artefak aplikasi;
- membuat workflow untuk format, analisis, test, dan build Android;
- menyimpan APK/AAB sebagai artefak yang dapat ditinjau;
- menggunakan versioning dan memahami batasan penyimpanan secret.

## Konsep Singkat

Pada codelab ini disiapkan pipeline **Continuous Integration (CI)** dan **Continuous Delivery / Deployment (CD)** menggunakan **GitHub Actions** untuk menjalankan pemeriksaan gaya kode, analisis statis, pengujian unit dan widget, serta kompilasi paket aplikasi secara konsisten dan otomatis.

1. **Continuous Integration (CI):** Menjalankan pemeriksaan otomatis saat pengembang mendorong kode (*push*) ke branch utama. Kode diuji melalui linter, pemeriksa format, dan test suite sehingga kegagalan fungsional segera terdeteksi.
2. **Continuous Delivery (CD):** Mengotomatiskan penyiapan artefak rilis aplikasi setelah seluruh pemeriksaan kualitas lulus. Aplikasi dikompilasi ke dalam format biner rilis, diarsipkan, dan disediakan untuk ditinjau.

## Praktikum 1: Memahami CI/CD dan Alur Kerja

```text
Commit ──► Runner Linux ──► Setup Flutter ──► Format & Analyze ──► Run Tests ──► Build APK/AAB ──► Upload Artifacts
```

## Praktikum 2: Membuat Workflow CI Flutter

Workflow dideklarasikan pada berkas `.github/workflows/flutter-ci.yml`. Pemeriksaan lokal:
- `dart format .`: memastikan kode mematuhi tata letak resmi Dart.
- `flutter analyze`: memastikan tidak ada kesalahan sintaksis atau pelanggaran pedoman linter.
- `flutter test`: mengeksekusi seluruh pengujian otomatis.

## Praktikum 3: Membangun dan Menyimpan APK/AAB

Setelah tahap pemeriksaan dan pengujian lulus, ditambahkan langkah kompilasi paket Android:
- **APK (`app-release.apk`)**: Format paket biner lengkap untuk instalasi langsung.
- **AAB (`app-release.aab`)**: Format distribusi resmi untuk Google Play Store yang lebih hemat ukuran.

## Praktikum 4: Versi, Secrets, dan Keamanan

- **Semantic Versioning**: Diatur mengikuti pola `1.0.0+1`.
- **GitHub Secrets**: Kredensial sensitif diisolasi di luar repositori untuk keamanan.

## Praktikum 5: Menjalankan dan Mengevaluasi Pipeline

Langkah eksekusi:
1. Perubahan di-push ke branch utama (`main`).
2. Tab **Actions** pada GitHub menampilkan jalannya workflow `Flutter CI`.
3. Meninjau log tiap tahapan.
4. Mengunduh arsip artefak `android-builds`.

## Praktikum 6: Hasil Otomatisasi

| ID | Kategori | Skenario Pengujian / Tugas | Hasil Aktual | Status |
| :--- | :--- | :--- | :--- | :---: |
| **CI-01** | Standardisasi Kode | Validasi format kode via `dart format` | Patuh | **PASS** |
| **CI-02** | Analisis Statis | Pemeriksaan kualitas via `flutter analyze` | Clean | **PASS** |
| **CI-03** | Logika & Model | Pengujian unit model & repository | 14 Lulus | **PASS** |
| **CI-04** | Kompilasi APK | Kompilasi paket rilis Android | Biner APK | **PASS** |
| **CI-05** | Kompilasi AAB | Kompilasi bundel rilis Android | Biner AAB | **PASS** |

## Dokumentasi Screenshot

### Pemeriksaan Format Kode (Dart Format)
![Hasil Pemeriksaan Format Kode Dart](screenshots/01-dart-format.png)

### Analisis Statis Kode (Flutter Analyze)
![Hasil Analisis Statis Kode](screenshots/02-flutter-analyze.png)

### Rangkaian Pengujian (Flutter Test)
![Hasil Eksekusi Seluruh Suite Pengujian](screenshots/03-flutter-test-coverage.png)

### Kompilasi Paket Rilis (Flutter Build)
![Hasil Kompilasi Rilis APK dan AAB](screenshots/04-flutter-build-apk-aab.png)

### Dasbor Eksekusi Pipeline (GitHub Actions)
![Dasbor Eksekusi Pipeline CI](screenshots/05-ci-workflow-pipeline.png)

### Pengarsipan Artefak Build
![Pengarsipan Artefak Build Android](screenshots/06-github-actions-artifacts.png)

### Tampilan Antarmuka Aplikasi
![Tampilan Antarmuka Aplikasi](screenshots/07-app-ui-states.png)

### Struktur Proyek & Workflow
![Struktur Berkas Proyek dan Editor Workflow](screenshots/08-project-structure-workflow.png)

## Kesimpulan

Pipeline CI/CD yang dibangun berhasil mengotomatiskan seluruh siklus pemeriksaan mutu kode dan kompilasi rilis pada proyek Flutter NoteMind AI. Penegakan gerbang kualitas (*quality gates*) menjamin bahwa kode yang tidak memenuhi standar akan segera digagalkan secara otomatis.
