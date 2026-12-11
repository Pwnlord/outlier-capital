#!/bin/zsh
# Downloads the index.html of three earlier Outlier Capital deployments.
cd /Users/mac/Documents/outlier_capital || exit 1
mkdir -p versions/_pulled
for d in i2a43xqr1 b1369vb15 dpwnw73gc; do
  npx -y vercel@latest curl "https://outliercapital-$d-patcia49-9736s-projects.vercel.app/" -- --silent > "versions/_pulled/$d.html"
  echo "$d: $(wc -c < versions/_pulled/$d.html) bytes"
done
