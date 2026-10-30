#!/usr/bin/env bash
# Regenerate Tony-Semeraro-Resume.pdf from the built page.
set -eo pipefail
cd "$(dirname "$0")"
source ~/.rvm/scripts/rvm && rvm use 3.4.9 >/dev/null
bundle exec jekyll build >/dev/null
python3 -m http.server 8803 --directory _site >/dev/null 2>&1 </dev/null &
SRV=$!; sleep 1
/usr/bin/chromium-browser --headless --no-sandbox --disable-gpu --no-pdf-header-footer \
  --virtual-time-budget=4000 --print-to-pdf=Tony-Semeraro-Resume.pdf http://localhost:8803/ >/dev/null 2>&1
kill "$SRV"
bundle exec jekyll build >/dev/null
echo "Wrote Tony-Semeraro-Resume.pdf"
