# Push checklist — AI Beta Edition 2.2.0 (do not run until approved)

## 1. Repo

- [ ] Create or confirm GitHub repo (suggested: `institutional-charts` under `misterbalmer`)
- [ ] Push this folder: `README.md`, `screenshots/`, `.gitignore` only (no MSI in git)

## 2. Release tag

- **Tag:** `AI_Beta_Edition_2.2.0` — must match MSI exactly
- **Title:** `Institutional Charts — AI Beta Edition 2.2.0 (Windows x64)`
- **MSI filename (exact):** `Institutional Charts_AI_Beta_Edition_2.2.0_x64_en-US.msi`

## 3. Release assets (upload in GitHub UI)

Source files on disk:

```
_IC/desktop-tauri/src-tauri/target/release/bundle/msi/
  Institutional Charts_AI_Beta_Edition_2.2.0_x64_en-US.msi   (~15 MB)
```

Optional: attach `screenshots/Konsole.png` and `screenshots/Chart.png` again as release assets (README already embeds from repo).

## 4. Release notes (paste into GitHub)

Paste the full `README.md` body into the GitHub release notes (Install + optional AI agent sections).

## 5. Cross-links after publish

- [ ] `ic-ai-connector` README → link to this release
- [ ] institutionalcharts.com download page (when ready)
- [ ] Discord announcement

## 6. Verify before announcing

- [ ] Clean Windows VM: MSI installs
- [ ] Konsole runs, license validates
- [ ] Egress POST reaches AI Connector (`http://ic.snapshot:8080`)
- [ ] `ic_context.trade_engine.symbols[*].sr` present on 15m cycle