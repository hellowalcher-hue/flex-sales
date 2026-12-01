#!/bin/sh
# Собирает сайт для GitHub Pages из studio/: обёртка страницы + свежие данные.
cd "$(dirname "$0")/.."
python3 studio/build.py
{
  printf '<!doctype html>\n<html lang="ru">\n<head>\n<meta charset="utf-8">\n<meta name="robots" content="noindex, nofollow">\n'
  sed -n '1,/^<\/style>/p' studio/index.html
  printf '</head>\n<body>\n'
  sed -n '/^<\/style>/,$p' studio/index.html | tail -n +2
  printf '</body>\n</html>\n'
} > site/index.html
cp studio/flex.json site/flex.json
printf 'User-agent: *\nDisallow: /\n' > site/robots.txt
touch site/.nojekyll
