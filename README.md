# bazy-wiedzy

Moje bazy wiedzy w jednym miejscu: **https://kanthakdominik.github.io/bazy-wiedzy/**

| Baza | Strona | Repozytorium (źródło treści) |
| --- | --- | --- |
| Elektronika i Telekomunikacja | [/bazy-wiedzy/eit/](https://kanthakdominik.github.io/bazy-wiedzy/eit/) | [EiT](https://github.com/kanthakdominik/EiT) |
| Fizyka | [/bazy-wiedzy/fizyka/](https://kanthakdominik.github.io/bazy-wiedzy/fizyka/) | [Fizyka](https://github.com/kanthakdominik/Fizyka) |
| Elektryka | [/bazy-wiedzy/elektryka/](https://kanthakdominik.github.io/bazy-wiedzy/elektryka/) | [Elektryka](https://github.com/kanthakdominik/Elektryka) |
| FPGA | [/bazy-wiedzy/fpga/](https://kanthakdominik.github.io/bazy-wiedzy/fpga/) | [FPGA](https://github.com/kanthakdominik/FPGA) |

## Jak to działa

- Treść każdej bazy żyje w jej własnym repozytorium (MkDocs Material, `tools/build_site.py`).
- To repozytorium buduje wszystkie cztery bazy i spis (`index.html`) razem
  (`zbuduj.sh`) i publikuje je jako jedną stronę GitHub Pages
  (`.github/workflows/pages.yml`, Settings → Pages → Source: „GitHub Actions”).
- Przebudowa startuje po pushu tutaj, po pushu w repozytorium bazy (`repository_dispatch`
  `baza-zmieniona`, wymaga sekretu `BAZY_WIEDZY_TOKEN` w repozytorium bazy), co noc i ręcznie
  (Actions → Deploy to GitHub Pages → Run workflow).
- Stare adresy (`/EiT/`, `/Fizyka/`, `/Elektryka/`, `/FPGA/`) publikują już tylko
  przekierowania na nowe (`tools/przekierowania.py` w repozytorium bazy).

Lokalnie:

```bash
pip install "mkdocs==1.6.1" "mkdocs-material==9.7.7"
mkdir -p zrodla && for r in EiT Fizyka Elektryka FPGA; do git clone --depth 1 https://github.com/kanthakdominik/$r zrodla/$r; done
./zbuduj.sh && python3 -m http.server -d _site
```
