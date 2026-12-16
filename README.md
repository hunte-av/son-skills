# son-skills (Antigravity Cockpit)

Google Antigravity için güncel küresel mühendislik kuralları (`GEMINI.md`), **57 küresel skill** ve **18 yerel eklenti (plugin)** paketi.

## İçindekiler

- **`GEMINI.md`**: 10 maddelik küresel mühendislik kuralları (Kalıcı Proje Hafızası, Graphify, Anti-Slop Tasarım, Clean Code, Depo Benimseme, `pdf.ornekleri`, NVIDIA SkillSpector Güvenlik Kapısı, Sıfır Tahmin & Anti-Halüsinasyon Protokolü, İşe Göre Eklenti Profil Haritası, Seçkin Türkçe & Belâgat Standardı).
- **`config/skills/`**: 57 küratörlü küresel skill (`clean-code`, `taste-skill`, `graphify`, `doc-to-markdown`, `insecure-defaults`, `differential-review`, `vibesec`, `bug-hunter`, `skill-inspector`, `playwright-cli`, `pdf-ornekleri`, BigQuery/GCP veri mühendisliği vb.).
- **`config/plugins/`**: 18 eklenti:
  - **Sürekli Açık (Çekirdek):** `context7`, `antigravity-clipboard-bridge`, `context-mode`, `cloak-env-secrets`
  - **Web / Kod & Deploy:** `vercel-plugin`, `cloudflare`, `supabase`, `gemini-api`, `conductor`
  - **Tasarım / UI:** `figma`
  - **Test / Denetim / QA & Araştırma:** `chrome-devtools-plugin`, `sre`, `antigravity-research-kit`
  - **Ofis / Takip / Otomasyon:** `notion`, `gdrive`, `gcalendar`, `gmail`, `n8n-skills`

---

## Hızlı Kurulum (Tek Komutla)

```bash
git clone https://github.com/hunte-av/son-skills.git
cd son-skills
```

### Linux / macOS / WSL
```bash
bash ./scripts/adopt.sh
```

### Windows (PowerShell)
```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\adopt.ps1
```

> **Not:** Mevcut bir `~/.gemini/GEMINI.md` dosyan varsa script üzerine yazmadan önce otomatik `.bak.<tarih>` yedeğini alır.
