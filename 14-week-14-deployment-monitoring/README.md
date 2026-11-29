# Week 14 - Deployment dan Monitoring (NoteMind AI)

**Nama:** Muhammad Nawfal Mawla Azhar  
**NIM:** 244107020174  
**Kelas:** TI-3G  

---

## Tujuan Pembelajaran

Setelah menyelesaikan modul ini, mahasiswa mampu:
- Menyiapkan kandidat rilis (*release candidate*) dengan skema *semantic versioning* dan *build number* yang tepat.
- Mengonfigurasi **Firebase Crashlytics** dan **Google Analytics** untuk pemantauan stabilitas aplikasi secara real-time.
- Menerapkan prinsip **PII-Free Telemetry** untuk menjaga privasi data sensitif pengguna.
- Menentukan keputusan rilis (*Go/Hold/Rollback*) berdasarkan metrik objektif (crash-free rate).
- Menggunakan AI secara bertanggung jawab untuk analisis log kesalahan dan investigasi akar masalah.

---

## Konsep Singkat

Minggu ke-14 berfokus pada transisi dari pipeline CI/CD ke distribusi nyata. Fokus utama adalah **observabilitas pasca-rilis**, di mana aplikasi dibekali kemampuan untuk melaporkan performa dan kesalahannya sendiri tanpa campur tangan manual.

1. **Release Candidate (RC):** Memastikan biner siap pakai dengan menaikkan versi menjadi `1.1.0+2`.
2. **Telemetri & Monitoring:** Menggunakan Firebase untuk menangkap sinyal "kesehatan" aplikasi.
3. **Privacy by Design:** Melakukan redaksi data otomatis (*auto-redacting sensitive data*) sebelum log dikirim ke server.

---

## Praktikum 1-3: Menyiapkan Kandidat Rilis & Distribusi

Langkah penyiapan biner rilis resmi:
- **Versioning:** `pubspec.yaml` diatur ke `version: 1.1.0+2`.
- **Git Tagging:** Menandai commit rilis dengan tag `v1.1.0-beta.1`.
- **Biner Rilis:** 
  - `app-release.aab` (Android App Bundle) untuk publikasi Google Play.
  - `app-release.apk` (APK mandiri) untuk pengujian langsung oleh tester.

---

## Praktikum 4-6: Konfigurasi Telemetri & Penggunaan AI

Implementasi arsitektur pemantauan pada NoteMind AI:
- **Global Error Boundary:** Menangkap galat fatal dan non-fatal secara otomatis.
- **Auto-Redaction:** Parameter sensitif seperti `email` atau `token` otomatis disamarkan menjadi `[REDACTED]`.
- **Telemetry Monitor UI:** Panel khusus di dalam aplikasi (icon hati) untuk memicu pengujian event dan meninjau audit log lokal.

---

## Hasil Otomatisasi & Verifikasi (Week 14)

| ID | Kategori | Skenario Pengujian / Tugas | Hasil Aktual | Status |
| :--- | :--- | :--- | :--- | :---: |
| **REL-01** | Versioning | Bump version ke `1.1.0+2` di `pubspec.yaml` | Terverifikasi | **PASS** |
| **REL-02** | Static Analysis | Jalankan `flutter analyze --fatal-infos` | Clean (0 issues) | **PASS** |
| **REL-03** | Test Suite | Eksekusi seluruh rangkaian `flutter test` | 14 Lulus | **PASS** |
| **REL-04** | Error Handling | Integrasi `FirebaseCrashlytics` & `TelemetryService` | Aktif | **PASS** |
| **REL-05** | PII Sanitization | Filter otomatis data sensitif (PII-Free) | Terverifikasi | **PASS** |
| **REL-06** | Release Decision | Evaluasi metrik stabilitas (*crash-free* 100%) | Status: **GO** | **PASS** |

---

## Dokumentasi Screenshot

### 1. Penetapan Versi Kandidat Rilis
> Konfigurasi versi `1.1.0+2` di `pubspec.yaml` untuk keperluan internal testing track.
![Candidate Version](screenshots/01-candidate-version-commit.png)

### 2. Pemeriksaan Format & Analisis Statis
> Memastikan seluruh 32 berkas kode bersih dari galat linter dan warning sebelum build.
![Format & Analyze](screenshots/02-dart-format-analyze.png)

### 3. Rangkaian Pengujian Otomatis
> Menjalankan seluruh unit dan widget test untuk menjamin integritas fitur AI.
![Test Suite](screenshots/03-flutter-test-coverage.png)

### 4. Kompilasi Biner Rilis (AAB & APK)
> Berhasil menghasilkan paket biner rilis resmi untuk distribusi.
![Build AAB APK](screenshots/04-flutter-build-aab-apk.png)

### 5. Konfigurasi Track Pengujian Internal
> Pengaturan saluran distribusi untuk kelompok penguji terbatas.
![Internal Track](screenshots/05-internal-distribution-track.png)

### 6. Implementasi Arsitektur TelemetryService
> Kode sumber pengelolaan error handler dan sensor analitik non-sensitif.
![Telemetry Code](screenshots/06-telemetry-architecture-code.png)

### 7. Tampilan Panel Beta Monitor (Milik Anda)
> Panel UI NoteMind AI untuk memicu simulasi crash dan meninjau log telemetri.
![Beta UI](screenshots/07-app-beta-telemetry-ui.png)

### 8. Dasbor Firebase Crashlytics
> Pemantauan laporan error dan kestabilan aplikasi secara real-time.
![Crashlytics Dashboard](screenshots/08-crashlytics-stacktrace-triage.png)

### 9. Rekaman Event Google Analytics
> Audit aliran event penggunaan fitur yang aman dari data pribadi.
![Analytics Events](screenshots/09-firebase-analytics-events.png)

### 10. Sanitasi Log AI & Investigasi
> Proses pembersihan data sebelum dianalisis oleh AI untuk mencari akar masalah.
![AI Triage](screenshots/10-ai-log-sanitization-triage.png)

### 11. Matriks Keputusan Rilis (Release Gate)
> Evaluasi akhir yang menetapkan status GO untuk rilis beta.
![Release Decision](screenshots/11-release-decision-matrix.png)

---

## Refleksi

1. **Kenapa rasio crash-free penting?**  
   Rasio ini adalah metrik kepercayaan. Jika di bawah 99%, rilis harus ditahan karena menandakan aplikasi tidak stabil bagi sebagian besar pengguna.
2. **Kapan data harus di-redact?**  
   Data harus disamarkan **sebelum** keluar dari perangkat pengguna. Data pribadi (email/token) tidak boleh menyentuh server monitoring pihak ketiga manapun.
3. **Bagaimana peran AI dalam Monitoring?**  
   AI membantu mengklasifikasikan stack trace yang rumit menjadi bahasa yang mudah dipahami, namun keputusannya tetap wajib diverifikasi oleh pengembang manusia.

---

## Struktur Folder Week 14

```
14-week-14-deployment-monitoring/
├── docs/
│   └── release-report.md           # Laporan rilis & triage AI
├── screenshots/                     # 11 Screenshot pembuktian
├── lib/
│   ├── services/
│   │   └── telemetry_service.dart   # Firebase Monitoring logic
│   └── features/study_ai/
│       └── presentation/widgets/
│           └── telemetry_monitor_sheet.dart # UI Monitor
└── pubspec.yaml                     # version: 1.1.0+2
```
