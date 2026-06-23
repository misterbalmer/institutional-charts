# Institutional Charts — AI Beta Edition 2.2.0

**Windows x64**

This is a **beta edition** — charts plus **IC Konsole** (statistical analysis on **CMC top 500** by market cap; roughly **300 liquid perps** show in the grid). Optionally connect an **AI agent** via the [IC AI Connector](https://github.com/misterbalmer/ic-ai-connector); every 15 minutes Konsole sends the **top 20** coins to the agent. Nothing leaves your machine unless you set that up.

Prefer the stable app without AI? Get **Institutional Charts** from the [Microsoft Store](https://apps.microsoft.com/detail/9N9MPTH3CBSP) — same Konsole and charts, no AI egress.

---

## Install

1. Download `Institutional Charts_AI_Beta_Edition_2.2.0_x64_en-US.msi` from **GitHub Releases** (tag `AI_Beta_Edition_2.2.0`).
2. Run the installer and open **Institutional Charts**.
3. Enter your license key ([trial](https://institutionalcharts.com/trial/) · [pricing](https://institutionalcharts.com/pricing/)).
4. Open **IC Konsole** — the full coin grid should load.

---

## AI agent (optional)

1. Install [ic-ai-connector](https://github.com/misterbalmer/ic-ai-connector) on the same PC.
2. Run `.\scripts\setup-ic-egress.ps1` once to pair IC with the connector.
3. Restart Institutional Charts. Konsole will send the top 20 snapshot every 15 minutes.
4. Add your LLM key in the connector dashboard at **http://127.0.0.1:8080/**

---

## Requirements

| | |
|--|--|
| OS | Windows 10/11, 64-bit |
| RAM | 8 GB+ |
| License | Valid IC license |

[pricing](https://institutionalcharts.com/pricing) · [Discord](https://discord.gg/rk9Se5wCAD)

Trading is risky. This is software, not financial advice.