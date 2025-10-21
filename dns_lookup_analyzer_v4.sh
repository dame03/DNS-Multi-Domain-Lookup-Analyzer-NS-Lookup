#!/bin/bash
# ======================================================
# 🧠 DNS Multi-Domain Lookup Analyzer v4
# Made by: dame
# ======================================================

LOG_DIR="./logs"
LOG_FILE="$LOG_DIR/dns_lookup_$(date +%F).log"
HOST_FILE="domains.txt"

# Buat folder log kalau belum ada
mkdir -p $LOG_DIR

# Kalau file domain belum ada, buat otomatis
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
    echo ""
    echo "🔸 Domain: $DOMAIN"

    # Cek waktu resolusi DNS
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
