# Kemasan driver Qualcomm Adreno 720 (belum diuji di HP)

1. Di PC: aktifkan USB debugging di HP, lalu jalankan `./pull.sh` (butuh adb).
2. Buat repo GitHub **private**, upload semua file termasuk `blobs/`.
3. Tab Actions > Pack Qualcomm A720 > Run workflow, lalu unduh artifact.
4. Import `qcom-a720.zip` di aplikasi yang mendukung AdrenoTools.

Driver dari HP sendiri sama dengan driver sistem. Agar ada perubahan, isi `blobs/`
dengan driver dari firmware yang lebih baru. File milik Qualcomm: jangan disebarkan.
