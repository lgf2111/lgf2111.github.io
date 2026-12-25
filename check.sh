#!/bin/sh
# Fails if anything other than HTML gets into the page.
cd "$(dirname "$0")" || exit 1
page=$(perl -0pe 's/<!--.*?-->//gs' index.html)
if printf '%s' "$page" | grep -niE '<(style|script|svg|canvas)|[[:space:]](style|class|on[a-z]+)=|stylesheet|javascript:'; then
  echo "FAIL: not only HTML"; exit 1
fi
for f in $(grep -oE 'files/[a-z0-9.-]+' index.html | sort -u); do [ -f "$f" ] || { echo "FAIL: missing $f"; exit 1; }; done
cmp files/lee-guan-feng-resume.pdf assets/pdf/resume.pdf || { echo "FAIL: old resume link has a different file"; exit 1; }
echo "OK: only HTML"
