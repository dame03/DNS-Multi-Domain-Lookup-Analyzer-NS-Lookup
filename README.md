# DNS-Multi-Domain-Lookup-Analyzer-NS-Lookup
Awww yes bro 😎 ini dia versi **README.md** yang *lebih ringan, jelas, dan enak dibaca* — bukan yang formal banget, tapi tetap keliatan **profesional dan to the point**.
Cocok banget buat GitHub lo biar dosen, teman, atau siapa pun yang mampir langsung ngerti maksud project lo tanpa harus scroll panjang-panjang.

---

````markdown
# 🌐 DNS Multi-Domain Lookup Analyzer v4

### 🔍 Simple DNS Diagnostic Tool — Made by dame

---

## 🧠 Tentang Proyek

**DNS Multi-Domain Lookup Analyzer v4** adalah script sederhana berbasis **Bash** untuk melakukan **pengecekan DNS (Domain Name System)** secara otomatis ke beberapa domain sekaligus.

Tujuannya buat memantau apakah domain bisa di-*resolve* dengan benar, melihat IP hasil resolve, tahu DNS server yang dipakai, dan ngukur waktu respon DNS-nya.

Singkatnya: ini kayak *speed test tapi buat DNS resolver* ⚡

---

## ⚙️ Fitur Utama

- 🔁 Cek banyak domain otomatis  
- 🌍 Tampilkan IP hasil *resolve*  
- ⏱️ Hitung waktu respon DNS (ms)  
- 📦 Simpan hasil ke log harian  
- 🧠 Auto buat file domain default kalau belum ada  

---

## 🧩 Apa yang Dibutuhkan

Script ini bisa jalan di semua Linux/Mac (termasuk DevASC).  
Pastikan lo punya:
- `bash`
- `nslookup` (biasanya udah ada di Linux)
- akses terminal

---

## 🚀 Cara Menjalankan

1️⃣ Simpan script dengan nama:
```bash
nano dns_lookup_analyzer_v4.sh
````

2️⃣ Paste isi script di bawah ini dan simpan (`CTRL + O`, lalu `CTRL + X`):

```bash
#!/bin/bash
# ======================================================
# 🧠 DNS Multi-Domain Lookup Analyzer v4
# Made by: dame
# ======================================================

LOG_DIR="./logs"
LOG_FILE="$LOG_DIR/dns_lookup_$(date +%F).log"
HOST_FILE="domains.txt"

mkdir -p $LOG_DIR

if [ ! -f "$HOST_FILE" ]; then
    echo "youtube.com" > $HOST_FILE
    echo "facebook.com" >> $HOST_FILE
    echo "netacad.com" >> $HOST_FILE
    echo "google.com" >> $HOST_FILE
    echo "github.com" >> $HOST_FILE
fi

echo "=============================================="
echo "🌐 DNS Multi-Domain Lookup Analyzer v4"
echo "🕒 Tanggal: $(date)"
echo "=============================================="

while read DOMAIN; do
    [ -z "$DOMAIN" ] && continue
    echo ""
    echo "🔸 Domain: $DOMAIN"

    START_TIME=$(date +%s%3N)
    RESULT=$(nslookup $DOMAIN 2>/dev/null)
    STATUS=$?
    END_TIME=$(date +%s%3N)
    ELAPSED=$((END_TIME - START_TIME))

    if [ $STATUS -eq 0 ]; then
        IP=$(echo "$RESULT" | grep -m1 "Address:" | awk '{print $2}')
        SERVER=$(echo "$RESULT" | grep -m1 "Server:" | awk '{print $2}')
        echo "✅ Status: Resolved"
        echo "🌍 IP Address: $IP"
        echo "🧩 DNS Server: $SERVER"
        echo "⏱️  Waktu Resolusi: ${ELAPSED} ms"
        echo "[OK] $DOMAIN | IP=$IP | DNS=$SERVER | Time=${ELAPSED}ms" >> $LOG_FILE
    else
        echo "❌ Status: Failed to resolve"
        echo "[FAIL] $DOMAIN | Gagal resolve" >> $LOG_FILE
    fi

    echo "----------------------------------------------"
done < $HOST_FILE

echo ""
echo "📁 Log tersimpan di: $LOG_FILE"
echo "=============================================="
echo "✅ DNS Lookup Analyzer selesai dijalankan!"
```

3️⃣ Kasih izin biar bisa dijalankan:

```bash
chmod +x dns_lookup_analyzer_v4.sh
```

4️⃣ Jalankan:

```bash
./dns_lookup_analyzer_v4.sh
```

---

## 📄 Contoh Hasil Output

```
==============================================
🌐 DNS Multi-Domain Lookup Analyzer v4
🕒 Tanggal: Tue Oct 21 21:45:00 2025
==============================================

🔸 Domain: youtube.com
✅ Status: Resolved
🌍 IP Address: 142.250.190.78
🧩 DNS Server: 8.8.8.8
⏱️  Waktu Resolusi: 121 ms
----------------------------------------------

🔸 Domain: facebook.com
✅ Status: Resolved
🌍 IP Address: 157.240.20.35
🧩 DNS Server: 8.8.8.8
⏱️  Waktu Resolusi: 115 ms
----------------------------------------------

🔸 Domain: netacad.com
❌ Status: Failed to resolve
----------------------------------------------

📁 Log tersimpan di: logs/dns_lookup_2025-10-21.log
==============================================
✅ DNS Lookup Analyzer selesai dijalankan!
```

---

## 📁 Struktur Folder

```
📦 dns-lookup-analyzer/
 ┣ 📜 dns_lookup_analyzer_v4.sh
 ┣ 📜 domains.txt
 ┗ 📂 logs/
    ┗ 📜 dns_lookup_2025-10-21.log
```

---

## 🔧 Tips & Trik

🕒 Jalankan otomatis tiap 5 menit:

```bash
watch -n 300 ./dns_lookup_analyzer_v4.sh
```

🧠 Edit domain yang mau dicek di `domains.txt`, pisahkan per baris:

```
youtube.com
facebook.com
netacad.com
```

📈 Hasil disimpan otomatis di folder `logs/`, bisa lo pakai buat laporan analisis jaringan.

---

## 💬 Penutup

Script ini dibuat buat latihan, observasi, dan analisis jaringan biar lebih mudah dipahami.
Lo bisa kembangin sendiri — misalnya:

* Tambah fitur notifikasi kalau domain gagal resolve
* Bandingin hasil antar DNS server (8.8.8.8 vs 1.1.1.1)
* Kirim hasilnya otomatis ke dashboard web

---

👨‍💻 **Created by:** dame
