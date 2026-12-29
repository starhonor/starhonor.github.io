# ZYSL New Energy — Official Static Site (GitHub Pages)

Bilingual/multilingual corporate site + 11-language 2026 product catalogue for
**Guangdong Zhongyu Shenglong New Energy Co., Ltd.** (China) and **NEXWATT SDN. BHD.** (Malaysia).

This repository **is** the GitHub Pages site root. No build step, no framework, no dependencies —
pure HTML/CSS/JS.

**Live site: https://starhonor.github.io/** — repository
[`starhonor/starhonor.github.io`](https://github.com/starhonor/starhonor.github.io),
Pages source = GitHub Actions (`build_type: workflow`).

> The requested `zysl.github.io` domain belongs to the pre-existing GitHub **organization** `zysl`
> (created 2018, not owned by the `starhonor` account), so it cannot be used for this deployment.
> The user-site domain `starhonor.github.io` was used instead at the owner's direction.
> If you later gain admin rights on the `zysl` organisation, create `zysl/zysl.github.io`,
> push this same repository there, and add a `CNAME` only if you also own a custom domain.

## Contents

| Path | What it is |
|---|---|
| `index.html` | Corporate homepage (EN): hero, 6 product lines, applications, 11-language catalogue, company video, contact |
| `languages.html` | Compact "all editions" index, one card per language |
| `ZYSL_Catalogue_2026_<CODE>.html` | 11 online catalogue editions (ZH EN FR AR ES PT RU MS TH VI HI) |
| `pdf/ZYSL_Catalogue_2026_<CODE>.pdf` | Print-ready A4 PDF for each edition |
| `assets/pick/` | All catalogue images (43 files, ~2.6 MB) |
| `ZYSL_Company_Profile_2026.mp4` | 50-second company profile video (~9 MB) |
| `404.html` | Friendly not-found page |
| `.nojekyll` | Disables Jekyll processing on Pages |
| `.github/workflows/deploy-pages.yml` | Official `actions/deploy-pages` workflow; auto-deploys on push to `main` |
| `deploy.sh` | Optional one-shot: create the GitHub repo with a token and push |

All links are **relative**, so the site works both at a domain root and under a project sub-path.

## Publish (first time — already done on 2026-12-29)

The repo `starhonor/starhonor.github.io` was created with the GitHub API, Pages was set to
`build_type: workflow`, and `main` was pushed. Any later `git push` re-deploys automatically via
`.github/workflows/deploy-pages.yml`. Keep the repo **public** (free-account requirement).

For reference, the equivalent manual routes are below.

### Option A — GitHub web UI (no token needed)

1. Create a **public** empty repository on GitHub (e.g. `zysl-energy-catalogue`). Do **not** add a README/licence.
2. In Git Bash, from this `site/` folder:
   ```bash
   git remote add origin https://github.com/<USER>/<REPO>.git
   git branch -M main
   git push -u origin main
   ```
3. In the repo: **Settings → Pages → Build and deployment → Source: GitHub Actions**.
   The workflow runs automatically on the push; wait ~1–2 minutes.
4. Open `https://<USER>.github.io/<REPO>/`.

> Naming the repo `<USER>.github.io` publishes at the domain root instead.

### Option B — one-shot with a Personal Access Token

Requires `curl` and Git Bash. The token needs `repo` scope (classic) or *Administration: write* + *Contents: write* (fine-grained).

```bash
export GITHUB_USER='your-github-username'
export GITHUB_REPO='zysl-energy-catalogue'
export GITHUB_TOKEN='ghp_xxxxxxxxxxxxxxxxxxxx'
bash deploy.sh
```

The token is used only for the API call and the push URL — it is never written into `.git/config`.
Then enable **Settings → Pages → Source: GitHub Actions**.

### Custom domain (optional)

Add a `CNAME` file containing your domain at the repo root and point the DNS record at
`<USER>.github.io`. GitHub Pages will then serve the site on that domain.

## Local preview

```bash
cd site
python -m http.server 8080
# open http://localhost:8080/
```

## Update workflow (after changing catalogue content)

From the parent folder `忠煜晟隆_产品手册/`:

```bash
python _work/build.py          # rebuild 11 HTML editions
python _work/paginate.py       # regenerate 11 paginated PDFs
python _work/make_site.py      # sync HTML/PDF/images/video into site/ and re-inject site navigation
cd site && git add -A && git commit -m "Update catalogue" && git push
```

`make_site.py` never touches `index.html`, `404.html`, `README.md`, `deploy.sh` or the workflow.

## Notes

- GitHub Pages works with **public** repos on free accounts; private repos require a paid plan.
- Keep the site under ~1 GB and each file under 100 MB (current total ≈ 52 MB).
- Specifications are selection guidance; final configuration is subject to quotation and contract.
- Contact: Wong Teck Yong · Sales Manager · `+60-178137035` (Mobile / WeChat / WhatsApp / Zalo / Telegram / VK) · `drhuang9053@gmail.com`.
