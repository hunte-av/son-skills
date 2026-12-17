# son-skills (Antigravity Cockpit)

Google Antigravity için **Windows, macOS ve Linux** uyumlu küresel mühendislik kuralları (`GEMINI.md`), **57 küresel skill klasörü** ve **18 yerel eklenti** (toplam **255 `SKILL.md`**) paketi.

## İçindekiler

- **`GEMINI.md`**: 10 maddelik çapraz platform küresel mühendislik kuralları (Kalıcı Proje Hafızası, Graphify, Anti-Slop Tasarım, Clean Code, Depo Benimseme, `pdf.ornekleri`, NVIDIA SkillSpector Güvenlik Kapısı, Sıfır Tahmin & Anti-Halüsinasyon Protokolü, İşe Göre Eklenti Profil Haritası, Seçkin Türkçe & Belâgat Standardı).
- **`config/skills/`**: 57 küratörlü küresel skill klasörü (`67 SKILL.md` — `clean-code`, `taste-skill`, `graphify`, `doc-to-markdown`, `insecure-defaults`, `differential-review`, `vibesec`, `bug-hunter`, `skill-inspector`, `playwright-cli`, `pdf-ornekleri`, BigQuery/GCP veri mühendisliği vb.).
- **`config/plugins/`**: 18 eklenti (`188 SKILL.md`):
  - **Sürekli Açık (Çekirdek):** `context7`, `antigravity-clipboard-bridge`, `context-mode`, `cloak-env-secrets`
  - **Web / Kod & Deploy:** `vercel-plugin`, `cloudflare`, `supabase`, `gemini-api`, `conductor`
  - **Tasarım / UI:** `figma`
  - **Test / Denetim / QA & Araştırma:** `chrome-devtools-plugin`, `sre`, `antigravity-research-kit`
  - **Ofis / Takip / Otomasyon:** `notion`, `gdrive`, `gcalendar`, `gmail`, `n8n-skills`

---

## Tek Komutla Kurulum (Önerilen)

### macOS & Linux
Terminal'i açıp yapıştır:
```bash
curl -fsSL https://raw.githubusercontent.com/hunte-av/son-skills/main/scripts/install.sh | bash
```

### Windows (PowerShell 5.1 / 7+)
PowerShell'i açıp yapıştır:
```powershell
irm https://raw.githubusercontent.com/hunte-av/son-skills/main/scripts/install.ps1 | iex
```

---

## Manuel Kurulum (Klonlayarak veya ZIP ile)

```bash
git clone https://github.com/hunte-av/son-skills.git
cd son-skills
```

| İşletim Sistemi | Komut / Yöntem |
| :--- | :--- |
| **macOS** | `bash ./scripts/adopt.sh` |
| **Windows (PowerShell)** | `powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\adopt.ps1` |
| **Windows (Çift Tık)** | `scripts\adopt.bat` dosyasına çift tıkla |
| **Linux / WSL** | `bash ./scripts/adopt.sh` |

> **Notlar:**
> - Mevcut bir `~/.gemini/GEMINI.md` dosyan varsa script üzerine yazmadan önce otomatik `.bak.<tarih>` yedeğini alır.
> - Windows'ta `robocopy` kullanıldığı için PowerShell 5.1'in iç içe klasör kopyalama hatası oluşmaz ve `git` satır sonları `.gitattributes` ile korunur.
> - `gcalendar`, `gdrive` ve `gmail` eklentilerinde güvenlik gereği OAuth `auth.json` dosyaları hariç tutulmuştur; yeni cihazda Antigravity üzerinden ilgili Google hesabınla yeniden giriş yapman yeterlidir.
