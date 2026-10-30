# tony-site-jekyll

Single-page resume site (Jekyll 4). The page at `/` is built from `_data/resume.yml`; `/resume/` redirects to `/`. No JS, no framework: one screen stylesheet (`stylesheets/style.css`) and one print stylesheet (`stylesheets/print.css`). Google Fonts is used only for Cousine.

## Setup

    source ~/.rvm/scripts/rvm && rvm use 3.4.9
    bundle install

## Preview / build

    bundle exec jekyll serve      # http://127.0.0.1:4000
    bundle exec jekyll build      # output in _site/

## Editing the resume

All resume content lives in `_data/resume.yml` (bullets accept `**bold**`). No phone number is published anywhere; keep it that way.

## PDF

`/Tony-Semeraro-Resume.pdf` is generated from the built page with headless Chromium (no header/footer, uses print.css). Regenerate after any content change:

    ./regen-pdf.sh

(runs `jekyll build`, serves `_site` on port 8803, runs `chromium-browser --headless --no-sandbox --no-pdf-header-footer --print-to-pdf=Tony-Semeraro-Resume.pdf`, then rebuilds.)

## Deploy (manual)

Build, then sync `_site/` into a clone of the GitHub Pages repo (`tony-semeraro.github.io`). Use `--delete` so removed pages disappear, and keep `.git` out of the sync:

    bundle exec jekyll build
    rsync -a --delete --exclude .git --exclude '._*' _site/ /path/to/tony-semeraro.github.io/

Review `git status` in that repo, then commit and push from there. The old `blog/` and `recent/` directories were intentionally not ported.
