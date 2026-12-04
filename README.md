# Large File Scanner (PowerShell) / Pemindai File Besar (PowerShell)

[🇬🇧 English](#english) | [🇮🇩 Bahasa Indonesia](#bahasa-indonesia)

---

## English

A lightweight PowerShell utility to scan a target drive or directory for large files (default: **> 80 MB**), sort them from largest to smallest, and export the results into a timestamped `.csv` report.

### 📂 Repository Structure

- `scan.ps1` — Main PowerShell script that performs the recursive file scan and exports results to CSV.
- `run_scan.bat` — Batch launcher to bypass PowerShell execution policy restrictions when running `scan.ps1`.

### ✨ Features

- **Recursive Scanning:** Scans all subdirectories silently while skipping restricted system folders (`-ErrorAction SilentlyContinue`).
- **Customizable Threshold & Path:** Easily configure the target drive (`$path`) and minimum file size (`$minSize`).
- **Sorted CSV Output:** Exports `FileName`, `SizeMB`, and `Directory` sorted by file size in descending order.
- **Timestamped Reports:** Automatically generates unique filenames (`hasil_scan_yyMMdd_HHmm.csv`) in `C:\Users\Public\Documents`.

### 🚀 Usage

1. Place `scan.ps1` inside `C:\a-scanlargefile\` (or update the path inside `run_scan.bat` accordingly).
2. Double-click `run_scan.bat` or run the following command via **Command Prompt (CMD)**:
   ```cmd
   powershell -ExecutionPolicy Bypass -File "C:\a-scanlargefile\scan.ps1"
   ```
3. Wait for the scan to finish and press **Enter** to close the window.
4. Open the generated CSV report at `C:\Users\Public\Documents\hasil_scan_yyMMdd_HHmm.csv`.

### ⚙️ Configuration (`scan.ps1`)

Edit the variables at the top of `scan.ps1` to match your needs:

```powershell
\$path = "C:\"                              # Target drive or folder to scan
\$minSize = 80MB                            # Minimum file size threshold
\$outputDir = "C:\Users\Public\Documents"   # Output folder for the CSV report
```

---

## Bahasa Indonesia

Utilitas PowerShell ringan untuk memindai drive atau direktori tertentu guna menemukan file berukuran besar (default: **> 80 MB**), mengurutkannya dari yang terbesar ke terkecil, dan mengekspor hasilnya ke laporan `.csv` berstempel waktu.

### 📂 Struktur Repositori

- `scan.ps1` — Skrip utama PowerShell untuk melakukan pemindaian file secara rekursif dan menyimpan hasilnya ke CSV.
- `run_scan.bat` — File batch peluncur untuk melewati batasan *Execution Policy* PowerShell saat menjalankan `scan.ps1`.

### ✨ Fitur

- **Pemindaian Rekursif:** Memindai seluruh subfolder secara otomatis dan melewati folder sistem yang terkunci tanpa menghentikan proses (`-ErrorAction SilentlyContinue`).
- **Batas Ukuran & Lokasi Fleksibel:** Lokasi target (`$path`) dan batas ukuran minimal file (`$minSize`) dapat diubah dengan mudah.
- **Output CSV Terurut:** Mengekspor kolom `FileName`, `SizeMB`, dan `Directory` yang sudah diurutkan dari ukuran terbesar.
- **Laporan Berstempel Waktu:** Membuat nama file unik secara otomatis (`hasil_scan_yyMMdd_HHmm.csv`) di folder `C:\Users\Public\Documents`.

### 🚀 Cara Penggunaan

1. Simpan file `scan.ps1` di dalam folder `C:\a-scanlargefile\` (atau sesuaikan path di dalam `run_scan.bat`).
2. Klik dua kali `run_scan.bat` atau jalankan perintah berikut melalui **Command Prompt (CMD)**:
   ```cmd
   powershell -ExecutionPolicy Bypass -File "C:\a-scanlargefile\scan.ps1"
   ```
3. Tunggu hingga proses pemindaian selesai, lalu tekan **Enter** untuk menutup jendela terminal.
4. Buka hasil laporan CSV di `C:\Users\Public\Documents\hasil_scan_yyMMdd_HHmm.csv`.

### ⚙️ Konfigurasi (`scan.ps1`)

Ubah variabel di bagian atas `scan.ps1` sesuai kebutuhan:

```powershell
\$path = "C:\"                              # Drive atau folder target yang akan dipindai
\$minSize = 80MB                            # Batas minimal ukuran file
\$outputDir = "C:\Users\Public\Documents"   # Folder tujuan penyimpanan file CSV
```
