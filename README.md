Linux sunuculardaki yetkilendirme loglarını (`/var/log/auth.log`) analiz ederek Brute Force SSH saldırılarını otomatik tespit eden Bash tabanlı bir güvenlik aracıdır.

## 🎯 Özellikler ve Kazanımlar
* **Düzenli İfadeler (Regex):** `grep -oE` kullanılarak log satırlarından yalnızca geçerli IPv4 adresleri tam isabetle filtrelenir.
* **Dinamik Eşik Değeri (Threshold):** Sisteme entegre edilen eşik değeri mantığı sayesinde, yalnızca belirlenen sayının üzerinde başarısız giriş yapan IP'ler tespit edilir.
* **CSV Raporlama:** Zararlı IP'leri SIEM araçlarına, SOC analiz süreçlerine veya Firewall kara listelerine (Blacklist) doğrudan entegre edilebilecek veri yapılandırmasıyla dışa aktarır.

## 🚀 Kullanım

```bash
# Çalıştırma izni verilmesi
chmod +x log_analyzer.sh

# Varsayılan ayarlar ile tarama (Eşik Değeri: 5)
sudo ./log_analyzer.sh /var/log/auth.log

# Özel eşik değeri ile tarama (Örnek: 10 başarısız giriş)
sudo ./log_analyzer.sh /var/log/auth.log 10
