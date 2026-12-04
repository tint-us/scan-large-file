# Large File Scanner (PowerShell) / Pemindai File Besar (PowerShell)

[🇬🇧 English](#english) | [🇮🇩 Bahasa Indonesia](#bahasa-indonesia)

---

## English

A lightweight PowerShell utility to scan a target drive or directory for large files (default: **> 80 MB**), sort them from largest to smallest, and export the results into a timestamped `.csv` report.

### 📂 Repository Structure

- `scan.ps1` — Main PowerShell script that performs the recursive file scan and exports results to CSV[cite: 2].
- `run.bat` (Launcher Command) — One-line execution command to bypass PowerShell execution policy restrictions when running `scan.ps1`[cite: 1].

### ✨ Features

- **Recursive Scanning:** Scans all subdirectories silently while skipping restricted system folders (`-ErrorAction SilentlyContinue`)[cite: 2].
- **Customizable Threshold & Path:** Easily configure the target drive (`$path`) and minimum file size (`$minSize`)[cite: 2].
- **Sorted CSV Output:** Exports `FileName`, `SizeMB`, and `Directory` sorted by file size in descending order[cite: 2].
- **Timestamped Reports:** Automatically generates unique filenames (`hasil_scan_yyMMdd_HHmm.csv`) in `C:\Users\Public\Documents`[cite: 2].

### 🚀 Usage

1. Place `scan.ps1` inside `C:\a-scanlargefile\` (or update the path in the launcher command accordingly)[cite: 1].
2. Run the following command via **Command Prompt (CMD)** or save it as a `.bat` file[cite: 1]:
   ```cmd
   powershell -ExecutionPolicy Bypass -File "C:\a-scanlargefile\scan.ps1"
   ```[cite: 1]
3. Wait for the scan to finish and press **Enter** to close the window[cite: 2].
4. Open the generated CSV report at `C:\Users\Public\Documents\hasil_scan_yyMMdd_HHmm.csv`[cite: 2].

### ⚙️ Configuration (`scan.ps1`)

Edit the variables at the top of `scan.ps1` to match your needs[cite: 2]:

```powershell
\$path = "C:\"                              # Target drive or folder to scan
\$minSize = 80MB                            # Minimum file size threshold
\$outputDir = "C:\Users\Public\Documents"   # Output folder for the CSV report
```[cite: 2]

---

## Bahasa Indonesia

Utilitas PowerShell ringan untuk memindai drive atau direktori tertentu guna menemukan file berukuran besar (default: **> 80 MB**), mengurutkannya dari yang terbesar ke terkecil, dan mengekspor hasilnya ke laporan `.csv` berstempel waktu[cite: 2].

### 📂 Struktur Repositori

- `scan.ps1` — Skrip utama PowerShell untuk melakukan pemindaian file secara rekursif dan menyimpan hasilnya ke CSV[cite: 2].
- `run.bat` (Perintah Peluncur) — Perintah satu baris untuk melewati batasan *Execution Policy* PowerShell saat menjalankan `scan.ps1`[cite: 1].

### ✨ Fitur

- **Pemindaian Rekursif:** Memindai seluruh subfolder secara otomatis dan melewati folder sistem yang terkunci tanpa menghentikan proses (`-ErrorAction SilentlyContinue`)[cite: 2].
- **Batas Ukuran & Lokasi Fleksibel:** Lokasi target (`$path`) dan batas ukuran minimal file (`$minSize`) dapat diubah dengan mudah[cite: 2].
- **Output CSV Terurut:** Mengekspor kolom `FileName`, `SizeMB`, dan `Directory` yang sudah diurutkan dari ukuran terbesar[cite: 2].
- **Laporan Berstempel Waktu:** Membuat nama file unik secara otomatis (`hasil_scan_yyMMdd_HHmm.csv`) di folder `C:\Users\Public\Documents`[cite: 2].

### 🚀 Cara Penggunaan

1. Simpan file `scan.ps1` di dalam folder `C:\a-scanlargefile\` (atau sesuaikan path pada perintah peluncur)[cite: 1].
2. Jalankan perintah berikut melalui **Command Prompt (CMD)** atau simpan sebagai file `.bat`[cite: 1]:
   ```cmd
   powershell -ExecutionPolicy Bypass -File "C:\a-scanlargefile\scan.ps1"
   ```[cite: 1]
3. Tunggu hingga proses pemindaian selesai, lalu tekan **Enter** untuk menutup jendela terminal[cite: 2].
4. Buka hasil laporan CSV di `C:\Users\Public\Documents\hasil_scan_yyMMdd_HHmm.csv`[cite: 2].

### ⚙️ Konfigurasi (`scan.ps1`)

Ubah variabel di bagian atas `scan.ps1` sesuai kebutuhan[cite: 2]:

```powershell
\$path = "C:\"                              # Drive atau folder target yang akan dipindai
\$minSize = 80MB                            # Batas minimal ukuran file
\$outputDir = "C:\Users\Public\Documents"   # Folder tujuan penyimpanan file CSV
```[cite: 2]
