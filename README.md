# Analisis Kepuasan Mahasiswa dalam Menggunakan WhatsApp sebagai Media Koordinasi Tugas Kelompok

Proyek Akhir (*Project Based Learning*) mata kuliah **Statistika**
Fakultas Teknik, Universitas Sultan Ageng Tirtayasa (UNTIRTA)

## Informasi Tugas

| | |
|---|---|
| Mata kuliah | Statistika |
| Dosen pengampu | Ferdian Bangkit Wijaya, S.Stat., M.Si. |
| Kelas | Kelas A26 / Informatika / Semester 1 |
| Jenis tugas | Proyek Akhir, Project Based Learning |
| Luaran | Poster infografis, material analisis (repositori ini), publikasi Instagram (kolaborasi @infograteknik) |
| Tahun | 2026 |

## Anggota Kelompok

1. AZKA KHAIRUNNISA PUTRIARDIANI (3337260046)
2. ⁠AISKA PUTRI QIRANI (3337260107)
3. ⁠MAURA ZWIETZA TYASTARA EDNESDAY (3337260115)
4. ⁠LUTFIAH RAHMA KHOLIDA (3337260132)
5. ⁠AZKIA LATIFA ZAHRANI (3337260137)

## 1. Pendahuluan

**Latar belakang.** WhatsApp menjadi salah satu media komunikasi digital yang digunakan mahasiswa untuk berkoordinasi dan menyelesaikan tugas kelompok. Berbagai fitur yang tersedia mendukung pertukaran informasi dan dokumen. Namun, pengalaman pengguna dapat berbeda berdasarkan kemudahan penggunaan, keandalan performa, dan kelengkapan fitur.

**Rumusan masalah.** Bagaimana hubungan kemudahan penggunaan, keandalan performa, dan kelengkapan fitur dengan kepuasan mahasiswa dalam menggunakan WhatsApp untuk koordinasi tugas kelompok?

**Tujuan.** Menganalisis hubungan ketiga variabel independen dengan kepuasan pengguna, baik secara parsial maupun simultan.

**Manfaat.** Memberikan gambaran mengenai aspek WhatsApp yang berkaitan dengan kepuasan mahasiswa dalam melakukan koordinasi tugas kelompok.

## 2. Metodologi

- **Pendekatan:** kuantitatif
- **Sumber data:** kuesioner Google Forms
- **Responden:** 93 mahasiswa Fakultas Teknik (data lengkap, dari 97 tanggapan di file data)
- **Instrumen:** 8 pernyataan, skala Likert 1–5 (1 = sangat tidak setuju, 5 = sangat setuju)

**Variabel**

| Kode | Variabel | Peran |
|---|---|---|
| X1 | Kemudahan penggunaan | Variabel bebas |
| X2 | Keandalan performa | Variabel bebas |
| X3 | Kelengkapan fitur | Variabel bebas |
| Y | Kepuasan pengguna | Variabel terikat |

Skor tiap variabel adalah rata-rata dua pernyataan yang mewakilinya.

**Model dan alasan pemilihan.** Regresi linear berganda dengan metode *Ordinary Least Squares* (OLS), karena penelitian melibatkan tiga variabel independen dan satu variabel dependen. Model digunakan untuk menganalisis hubungan variabel secara parsial dan simultan.

**Persamaan model**

```
Y = 0,5945 + 0,2743 X1 + 0,0949 X2 + 0,5164 X3 + e
```

**Pengujian dan evaluasi**
- Statistik deskriptif
- Uji t (parsial), uji F (simultan), dan koefisien determinasi (R²), taraf signifikansi 5%
- Pemeriksaan asumsi: normalitas residual (Shapiro-Wilk), heteroskedastisitas (Breusch-Pagan), spesifikasi model (Ramsey RESET), multikolinearitas (VIF)

**Perangkat:** R versi 4.6.1 (RStudio), paket `tidyverse`, `car`, `lmtest`.

## 3. Hasil dan Pembahasan

### A. Statistik Deskriptif

| Variabel | Rata-rata |
|---|---|
| X1 Kemudahan penggunaan | 4,403 |
| X2 Keandalan performa | 4,253 |
| X3 Kelengkapan fitur | 4,317 |
| Y Kepuasan pengguna | 4,435 |

Rata-rata seluruh variabel berada di atas 4, menunjukkan kecenderungan penilaian positif dari responden.

### B. Hasil Regresi Linear Berganda

| Variabel | Koefisien | p-value | Keterangan |
|---|---|---|---|
| X1 Kemudahan penggunaan | 0,2743 | 0,0033 | Signifikan |
| X2 Keandalan performa | 0,0949 | 0,3018 | Tidak signifikan |
| X3 Kelengkapan fitur | 0,5164 | < 0,001 | Signifikan |

X1 dan X3 memiliki hubungan positif dan signifikan dengan kepuasan pengguna. X2 memiliki hubungan positif, tetapi tidak signifikan secara statistik. X3 memiliki koefisien terbesar.

### C. Uji Simultan dan Koefisien Determinasi

- F(3, 89) = 54,76; p < 0,001
- R² = 64,86%
- Adjusted R² = 63,68%

Model secara simultan signifikan. Ketiga variabel menjelaskan 64,86% variasi kepuasan pengguna, sedangkan 35,14% sisanya belum dijelaskan oleh model.

### D. Pemeriksaan Asumsi Regresi

| Pengujian | p-value | Keterangan |
|---|---|---|
| Shapiro-Wilk | 0,0011 | Residual tidak normal |
| Breusch-Pagan | 0,3102 | Tidak ada indikasi heteroskedastisitas |
| Ramsey RESET | 0,0058 | Spesifikasi model perlu ditinjau |

Nilai VIF berkisar antara 1,92 dan 2,41, sehingga tidak ditemukan indikasi multikolinearitas serius.

### E. Keterbatasan

- Data berasal dari survei persepsi 93 responden.
- Hasil regresi menunjukkan hubungan statistik, bukan bukti sebab-akibat.
- Residual tidak normal dan spesifikasi model perlu ditinjau, sehingga interpretasi dilakukan hati-hati.
- Jawaban menumpuk pada skor tinggi (4–5), sehingga sebaran kepuasan terbatas.
- Sampel didominasi mahasiswa Informatika, sehingga hasil belum dapat digeneralisasi ke seluruh mahasiswa Teknik.

## 4. Kesimpulan

Kemudahan penggunaan (X1) dan kelengkapan fitur (X3) memiliki hubungan positif dan signifikan dengan kepuasan mahasiswa. Keandalan performa (X2) belum menunjukkan hubungan yang signifikan. Secara simultan, ketiga variabel berhubungan signifikan dengan kepuasan pengguna, dengan nilai R² sebesar 64,86%.

**Rekomendasi.** Pengalaman pengguna WhatsApp untuk koordinasi tugas kelompok dapat terus ditingkatkan, terutama pada aspek kemudahan penggunaan dan pemanfaatan fitur koordinasi.

## Isi Repositori

| File | Keterangan |
|---|---|
| `kuesioner_penelitian.pdf` | Kuesioner penelitian |
| `surveir_kepuasan.csv` | Hasil survei (tanpa data identitas responden) |
| `analisis_regresi.R` | Kode analisis (R) |
| `Gambar1_Aktual_vs_Prediksi.png` | Grafik nilai aktual vs prediksi model (dihasilkan skrip) |

## Cara Menjalankan Ulang

1. Unduh semua file di repositori ini ke satu folder.
2. Buka `analisis_regresi.R` di RStudio.
3. Pasang paket bila belum ada: `install.packages(c("tidyverse", "car", "lmtest"))`
4. Atur folder kerja: **Session → Set Working Directory → To Source File Location**.
5. Jalankan seluruh skrip (**Ctrl + Shift + Enter**).

File data dibaca dengan pemisah titik koma (`sep = ";"`).

## Publikasi

Poster infografis:
