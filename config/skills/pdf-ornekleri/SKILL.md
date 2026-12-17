---
name: pdf-ornekleri
description: "Otonom ve Anti-AI Profesyonel PDF Tasarım Kütüphanesi (pdf.ornekleri). 3 görsel yoğunluk kategorisinde (Çok Şekilli, Orta Şekilli, Az/Hiç Şekilli) 10 araştırılmış Tasarım DNA'sı, Typst #import temaları, 'Kendin Seç' otonom karar motoru ve 2 modlu (Kalite Contact-Sheet QA / Ucuz 0-Görsel-Token) derleme sistemi. Kullanıcı PDF, rapor, ders çalışma notu, özet, planlayıcı, ödev, makale veya CV istediğinde mutlaka bu yeteneği kullan."
---

# `pdf.ornekleri` — Profesyonel Anti-AI PDF Tasarım & Otonom Seçim Sistemi

Bu yetenek, yapay zeka kokan (`ReportLab`/emoji/ucuz kutu) PDF'ler yerine **Tasarım DNA'sı (`dna.md`) + Modüler Typst Teması (`tema.typ`) + Tek Izgara Görsel Kontrol (`contact_sheet.py`)** mimarisiyle dergi, kurumsal rapor ve akademik yayın kalitesinde PDF üretir.

- **Kütüphane Kök Dizini:** `~/pdf.ornekleri` (veya `~/.gemini/antigravity/scratch/pdf.ornekleri`, Windows'ta `%USERPROFILE%\pdf.ornekleri`)
- **Ana Katalog:** `~/pdf.ornekleri/katalog.md`
- **Kırmızı Çizgiler (Anti-AI):** `~/pdf.ornekleri/anti-ai-kurallar.md`
- **Varsayılan PDF Çıktı Klasörü:** `~/Documents/Antigravity-PDFs/` (Tüm üretilen nihai PDF'ler doğrudan bu görünür klasöre kaydedilir ve varsayılan görüntüleyicide açılır: Linux `xdg-open`, macOS `open`, Windows `Start-Process`.)

---

## 1. Üç Görsel Yoğunluk Kategorisi ve 10 Stil DNA'sı

### A) ÇOK ŞEKİLLİ (Yüksek Görsel Yoğunluk — Kartlar, KPI, Bento Kutular, Akış Şeması & Gantt)
- **`01-saas-kpi-dashboard`**: Veri raporlama, satış/finans/büyüme analitiği, yönetim ve yatırımcı sunum raporu.
- **`02-infografik-studysheet`**: Görsel ders çalışma, sınav öncesi cheat-sheet, renk kodlu Tanım/Formül/Tuzak Bento kutuları ve algoritma akış zinciri.
- **`03-agile-roadmap-planner`**: Proje planlama, ürün/yazılım yol haritası (roadmap), 3 fazlı milestone kartları, Gantt zaman çubukları ve risk matrisi.

### B) ORTA ŞEKİLLİ (Dengeli Yapısal & Görsel — İnce Çizgiler, Yan Sütunlar, Vurgu Şeritleri & Tablolar)
- **`04-swiss-teknik-rapor`**: İsviçre (Swiss Grid) mühendislik ve mimari raporu, sistem şartnamesi, sol dikey şeritli teknik notlar ve kod blokları.
- **`05-cornell-ders-notu`**: Cornell + Tufte akademik ders çalışma notu (`%28` Sol Anahtar Kavram/Soru sütunu + `%72` Sağ Detaylı Not sütunu + Alt 30 saniyelik konu özeti).
- **`06-haftalik-calisma-planlayici`**: Haftalık/günlük ders çalışma programı, Top-3 öncelik bandı, onay kutulu (`[ ]`) Pomodoro görev kartları ve alışkanlık çizelgesi.
- **`07-executive-teklif-cv`**: Yönetici özeti (1-Page Memo), resmi proje teklif dosyası ve modern asimetrik CV / portfolyo.

### C) AZ YA DA HİÇ ŞEKİLLİ (Saf Tipografik — Sıfır Kutu/Süs, Maksimum Beyaz Boşluk & Okuma Konforu)
- **`08-editorial-dergi`**: Kinfolk/Monocle tarzı araştırma dosyası ve uzun okuma makalesi (krem kağıt `#FAF8F5`, güçlü Serif başlık, 2 sütunlu dergi dizgisi).
- **`09-akademik-ieee-makale`**: IEEE/ACM ve klasik LaTeX standardında üniversite ödevi, bilimsel makale, tez bölümü (Abstract, çift sütun, numaralı denklemler, Booktabs tablo).
- **`10-ultra-minimal-not`**: Zen ultra-minimalist hızlı belge, toplantı tutanağı, günlük ders/okuma özeti (`28mm` kenar boşluğu, sıfır şekil).

---

## 2. Çalışma Akışları (Komuta Göre Davranış)

### Durum 1: Kullanıcı "Özel PDF Hazırla ve Kendin Seç" (veya "Uygun Şablonla Hazırla") Derse
Kullanıcıya soru sorup bekletme! Doğrudan:
1. Otonom seçiciyi çalıştır:
   ```bash
   python3 ~/pdf.ornekleri/scripts/auto_selector.py "<kullanıcının konusu ve talebi>"
   ```
2. Seçilen stilin yalnızca `dna.md` ve `tema.typ` dosyasını oku (`referans.png` görselini tekrar okuyup token harcama!).
3. **"Kopyalama, İlham Al" Kuralı:** `tema.typ` dosyasını `#import` ederek kullanıcının içeriğine özel, özgün sayfa düzenini `.typ` olarak yaz. Asla emoji kullanma.
4. Derleme motorunu çalıştır:
   ```bash
   python3 ~/pdf.ornekleri/scripts/pdf_engine.py belge.typ cikti.pdf --mode <kalite|ucuz>
   ```
5. Eğer `kalite` modundaysa oluşan `cikti-contact-sheet.png` görselini `view_file` ile **1 kez** kontrol et (taşma/kayma varsa maksimum 1 düzeltme turu yap) ve kullanıcıya neden o şablonu seçtiğini 1 cümleyle açıklayarak PDF'i teslim et.

### Durum 2: Kullanıcı Sadece "Özel PDF Hazırla" Derse (Seçimi Kendisi Yapmak İsterse)
Önce konuya en uygun stili belirle, ardından kullanıcıya **tek seferde** şu kompakt soruyu sor:
> *"Kütüphanende 3 kategoride 10 stil var:*
> - *Çok Şekilli:* `[01]` SaaS KPI Raporu, `[02]` İnfografik Cheat-Sheet, `[03]` Proje Yol Haritası
> - *Orta Şekilli:* `[04]` Swiss Teknik Rapor, `[05]` Cornell Ders Notu, `[06]` Haftalık Çalışma Planlayıcı, `[07]` Executive Teklif/CV
> - *Az/Hiç Şekilli:* `[08]` Editorial Dergi, `[09]` Akademik IEEE Makale, `[10]` Ultra-Minimal Not
> *Konuna en uygun önerim **[Önerilen Stil]**; hangi tarzda ve hangi modda **(1: Kalite / 2: Ucuz-İdarelik)** hazırlayayım?"*

### Durum 3: Kullanıcı "Bunu PDF Kütüphaneme Ekle" Derse
Kullanıcının attığı görseli/PDF'i analiz et; `stiller/<XX-yeni-stil>/` altında `dna.md`, `tema.typ`, `ornek.typ`, `ornek.pdf` ve `referans.png` oluşturup `katalog.md` ile `scripts/auto_selector.py` dosyalarına kaydet.
