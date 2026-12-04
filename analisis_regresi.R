# =====================================================================
# PROJEK AKHIR STATISTIKA: ANALISIS KEPUASAN PENGGUNA WHATSAPP
# =====================================================================

library(tidyverse)
library(car)
library(lmtest) 

# 2. Membaca Data dari CSV 
data <- read.csv("surveir kepuasan.csv", sep = ";", stringsAsFactors = FALSE)

# 3. Membersihkan dan Menyesuaikan Nama Kolom
colnames(data) <- c(
  "Timestamp", "Program_Studi", "Pernah_WhatsApp", "Frekuensi",
  "X1_1", "X1_2", "X2_1", "X2_2", "X3_1", "X3_2", "Y_1", "Y_2"
)

# Mengubah kolom indikator kuesioner 
cols_num <- c("X1_1", "X1_2", "X2_1", "X2_2", "X3_1", "X3_2", "Y_1", "Y_2")
data[cols_num] <- lapply(data[cols_num], function(x) as.numeric(as.character(x)))

# Hapus baris yang mengandung NA (jika ada data kosong)
data <- na.omit(data)

# 4. Menghitung Skor Variabel (Rata-rata Indikator)
data$X1 <- (data$X1_1 + data$X1_2) / 2  # Kemudahan Penggunaan
data$X2 <- (data$X2_1 + data$X2_2) / 2  # Keandalan Performa
data$X3 <- (data$X3_1 + data$X3_2) / 2  # Kelengkapan Fitur
data$Y  <- (data$Y_1 + data$Y_2)   / 2  # Kepuasan

# 5. Analisis Statistik Deskriptif
cat("==================== STATISTIK DESKRIPTIF ======================\n")
cat(" \n")
print(summary(data[, c("X1", "X2", "X3", "Y")]))

cat(" \n")
cat(" \n")

# Standar deviasi tiap variabel
sds <- sapply(data[, c("X1", "X2", "X3", "Y")], sd)
print("Standar Deviasi:")
print(sds)
cat("================================================================\n")

cat(" \n")
cat(" \n")

# 6. Analisis Regresi Linier Berganda
model <- lm(Y ~ X1 + X2 + X3, data = data)
cat("\n================== RINGKASAN MODEL REGRESI ===================\n")
print(summary(model))
cat("==============================================================\n")

cat(" \n")
cat(" \n")

# 7. Uji Asumsi Klasik: Multikolinearitas (VIF)
cat("\n=============== NILAI VIF (MULTIKOLINEARITAS) ================\n")
cat(" \n")
print(vif(model))
cat("==============================================================\n")

cat(" \n")
cat(" \n")

cat("\n============== TAMBAHAN UJI ASUMSI KLASIK OLS =================\n")

# A. Uji Normalitas Residual (Shapiro-Wilk) - Syarat: p-value > 0.05
cat("\n--- 1. Uji Normalitas (Shapiro-Wilk) ---\n")
print(shapiro.test(residuals(model)))

# B. Uji Homoskedastisitas (Breusch-Pagan) - Syarat: p-value > 0.05
cat("\n--- 2. Uji Homoskedastisitas (Breusch-Pagan) ---\n")
print(bptest(model))

# C. Uji Linearitas (Ramsey RESET) - Syarat: p-value > 0.05
cat("\n--- 3. Uji Linearitas (Ramsey RESET) ---\n")
print(resettest(model))

cat("\n==============================================================\n")

cat(" \n")
cat(" \n")

# 8. MEMBUAT TABEL ILMIAH 
model_summary <- summary(model)
coef_table <- as.data.frame(model_summary$coefficients)
colnames(coef_table) <- c("B", "SE", "t_hitung", "p_value")
cat("\n============= TABEL HASIL REGRESI UNTUK LAPORAN =============\n")
cat("\n")
print(coef_table)
cat("==============================================================\n")

cat(" \n")
cat(" \n")

# 9. MEMBUAT GRAFIK ILMIAH (Scatter Plot Aktual vs Prediksi Model)
# Menambahkan nilai prediksi ke dalam dataframe
data$Prediksi <- predict(model)

# Membuat plot menggunakan ggplot2 
p <- ggplot(data, aes(x = Prediksi, y = Y)) +
  geom_point(color = "#1f4e78", size = 2.5, alpha = 0.8) +
  geom_abline(intercept = 0, slope = 1, color = "#8b0000", linewidth = 1) +
  labs(
    title = "Gambar 1. Nilai aktual dan nilai prediksi model regresi berganda",
    subtitle = "Titik dekat garis merah menunjukkan prediksi model yang akurat.",
    x = "Prediksi Model (Skor Kepuasan)",
    y = "Aktual (Skor Kepuasan)"
  ) +
  theme_minimal(base_size = 12) +
  theme(
    plot.title = element_text(face = "bold", size = 11),
    panel.grid.major = element_line(color = "grey85", linewidth = 0.5),
    panel.grid.minor = element_blank()
  )

# Menampilkan grafik di RStudio
print(p)

# Menyimpan grafik beresolusi tinggi (300 DPI) untuk poster infografis
ggsave("Gambar1_Aktual_vs_Prediksi.png", plot = p, width = 6, height = 5, dpi = 300)
