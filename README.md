# Camp Base de l’Everest · novembre 2026

Resum del trekking de 13 dies de Lukla al Camp Base de l’Everest i tornada, amb mapa i tracks GPX per descarregar.

## Web per descarregar

El botó «Tota la web» baixa `ebc-2026-web.zip` de la release `web`. L’Action `release` el regenera a cada push a `main`.

## Al NAS (Memory Alpha)

També és la pàgina **pública** `ebc` de Memory Alpha: `https://memory-alpha.<tailnet>.ts.net/page/ebc/`, sense PIN (etiqueta `ma.access: public` a `compose.yml`). El contenidor `page-ebc` (nginx, `Dockerfile` + `nginx.conf`) serveix els mateixos fitxers que el zip i genera `gpx/EBC-2026-tracks.zip` en construir-se.

```
bash scripts/deploy-nas.sh   # puja els fitxers a /volume1/docker/page-ebc, reconstrueix i refà la home de Memory Alpha
```

Cal l'SSH del NAS i el repo `memory-alpha` al costat d'aquest. Per fer-la privada (amb PIN), treu `ma.access: public` i torna a desplegar.

## PDFs

`pdf/` es genera amb `python3 tools/pdf/gen.py` (cal Python 3 i Google Chrome): mapes OSM amb els GPX i disseny «Expedició 1953». Llegeix les dades d'`index.html`, els tracks de `gpx/` i els horaris de `tools/pdf/times.json`.
