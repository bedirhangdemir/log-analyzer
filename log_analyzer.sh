#!/bin/bash

# Varsayılan değerler (Parametre girilmezse bunlar kullanılır)
LOG_FILE=${1:-/var/log/auth.log}
OUTPUT_FILE="suspicious_ips.csv"
THRESHOLD=${2:-5}

# CSV başlığını oluştur
echo "IP_Adresi,Basarisiz_Giris_Sayisi" > "$OUTPUT_FILE"

# Logları analiz et ve eşiği aşanları kaydet
grep "Failed password" "$LOG_FILE" | grep -oE "\b([0-9]{1,3}\.){3}[0-9]{1,3}\b" | sort | uniq -c | sort -nr | while read count ip; do
    if [ "$count" -ge "$THRESHOLD" ]; then
        echo "$ip,$count" >> "$OUTPUT_FILE"
    fi
done

echo "Eşik değerini aşan IP adresleri $OUTPUT_FILE dosyasına yazıldı."
