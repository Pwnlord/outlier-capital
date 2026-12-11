# Outlier Capital website

A single-page static site: no framework, no build step. Vercel serves the files as they are.

[![Deploy with Vercel](https://vercel.com/button)](https://vercel.com/new/clone?repository-url=https%3A%2F%2Fgithub.com%2FPwnlord%2Foutlier-capital&project-name=outlier-capital&repository-name=outlier-capital)

## Deploy (about 2 minutes)

**Option A: one click.** Press the **Deploy with Vercel** button above, sign in to Vercel with GitHub, and click **Deploy**. Vercel copies this repository to your own GitHub account and publishes the site.

**Option B: import.** In Vercel, choose **Add New → Project**, import this repository, leave every setting as it is (Framework Preset: **Other**, no build command, no output directory) and click **Deploy**.

After that, every push to `main` redeploys the site automatically.

## After the first deploy: update the domain in two places

Link previews on LinkedIn, WhatsApp and X need full web addresses. In `index.html`, near the top, replace `https://outliercapital.vercel.app` with your site's address in these tags:

- `og:url`
- `og:image` and `twitter:image`

Do this again if you later add a custom domain (Vercel → Project → Settings → Domains).

## What's in here

| Path | What it is |
|---|---|
| `index.html` | The whole site: styles at the top, page sections, then the JavaScript. |
| `reports.csv` | The research reports shown in the Reports section. One row per report. |
| `assets/` | Logo, sharing image and post images. |
| `docs/report-form-setup.md` | How to set up a Google Form so new reports appear on the site without editing code. |
| `versions/` | Earlier designs and backups. Not deployed. |

## Adding reports

- **Now:** add a row to `reports.csv` (newest first), commit and push.
- **Recommended:** follow `docs/report-form-setup.md`, then paste the Sheet's published CSV link into `REPORTS_SHEET_URL` in `index.html`. New reports then come straight from the form.

Rows without a LinkedIn post link are hidden on the site.
