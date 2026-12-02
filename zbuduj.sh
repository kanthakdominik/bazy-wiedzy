#!/usr/bin/env bash
# Buduje całą witrynę bazy-wiedzy do katalogu _site/:
#   _site/index.html            spis baz (index.html z tego repozytorium)
#   _site/<slug>/               strona MkDocs danej bazy, zbudowana z jej repozytorium
# Repozytoria baz muszą być sklonowane w zrodla/<Repo> (workflow robi to sam; lokalnie: git clone).
# Wymaga: python3, pip install "mkdocs==1.6.1" "mkdocs-material==9.7.7"
set -euo pipefail
cd "$(dirname "$0")"

BAZY="EiT:eit Fizyka:fizyka Elektryka:elektryka FPGA:fpga"

rm -rf _site
mkdir -p _site
cp index.html _site/
for para in $BAZY; do
  repo=${para%%:*}; slug=${para##*:}
  echo "== $repo → /bazy-wiedzy/$slug/"
  ( cd "zrodla/$repo"
    python3 tools/build_site.py
    # adres docelowy ustala ten skrypt, niezależnie od site_url zapisanego w repozytorium bazy
    sed -i "s#^site_url: .*#site_url: https://kanthakdominik.github.io/bazy-wiedzy/$slug/#" _site/mkdocs.yml
    mkdocs build --strict -f _site/mkdocs.yml )
  cp -r "zrodla/$repo/_site/public" "_site/$slug"
done
echo "gotowe: $(find _site -name '*.html' | wc -l) stron HTML"
