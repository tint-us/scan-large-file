$path = "C:\"  # Ganti dengan drive atau folder yang ingin kamu scan
$minSize = 80MB  # Ukuran minimal file yang akan dicari

# Format nama file hasil scan berdasarkan tanggal dan waktu
$timestamp = Get-Date -Format "yyMMdd_HHmm"
$outputDir = "C:\Users\Public\Documents"  # Ubah ke lokasi yang bisa diakses
#$outputDir = "%userprofile%\Documents"  # Ubah ke lokasi yang bisa diakses 
$outputFile = "$outputDir\hasil_scan_$timestamp.csv"

# Menampilkan pesan bahwa proses sedang berjalan
Write-Host "Scanning files lebih besar dari 100MB... Mohon tunggu..." -ForegroundColor Yellow

# Cari semua file yang lebih besar dari 100MB dan urutkan dari yang terbesar, lalu simpan ke CSV
Get-ChildItem -Path $path -Recurse -File -ErrorAction SilentlyContinue | 
    Where-Object { $_.Length -gt $minSize } | 
    Sort-Object Length -Descending | 
    Select-Object @{Name='FileName'; Expression={$_.Name}},
                  @{Name='SizeMB'; Expression={[math]::Round($_.Length / 1MB, 2)}},
                  @{Name='Directory'; Expression={$_.DirectoryName}} | 
    Export-Csv -Path $outputFile -NoTypeInformation

# Menampilkan pesan bahwa proses telah selesai
Write-Host "Scan selesai! File hasil disimpan di: $outputFile" -ForegroundColor Green

# Menunggu input dari pengguna agar command prompt tidak langsung tertutup
Write-Host "Tekan Enter untuk keluar..."
Read-Host
