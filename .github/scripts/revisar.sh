#!/usr/bin/env bash
# Revisiones rápidas de public/ antes de publicar (las corre pruebas.yml; también a mano).
set -euo pipefail
cd "$(dirname "$0")/../.."
falla() { echo "::error::$*"; exit 1; }
host=https://tocaltepetl.org

for f in public/og.png public/favicon.svg public/apple-touch-icon.png public/robots.txt public/sitemap.xml public/404.html; do
  [ -s "$f" ] || falla "Falta $f."
done
python3 -c "import sys, xml.etree.ElementTree as E; E.parse(sys.argv[1])" public/sitemap.xml || falla "sitemap.xml mal formado."
grep -qx "Sitemap: $host/sitemap.xml" public/robots.txt || falla "robots.txt sin la línea Sitemap."
grep -q "<loc>$host/</loc>" public/sitemap.xml || falla "sitemap.xml sin la portada."
grep -q "<link rel=\"canonical\" href=\"$host/\">" public/index.html || falla "index.html sin canonical."
grep -q "property=\"og:url\" content=\"$host/\"" public/index.html || falla "og:url distinto del canonical."
grep -q 'static.cloudflareinsights.com/beacon.min.js' public/index.html || falla "Falta el beacon de Cloudflare Web Analytics."
grep -q 'docs/privacidad.md' public/index.html || falla "Falta el enlace a «Cómo cuidamos tu privacidad»."
grep -q 'class="ver"' public/index.html || falla "Falta el marcador de versión."
echo "public/ en orden."
