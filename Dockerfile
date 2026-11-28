# Pàgina «ebc» de Memory Alpha (vegeu compose.yml). Els mateixos fitxers que el zip de la release «web».
FROM alpine:3.20 AS tracks
RUN apk add --no-cache zip
COPY gpx /gpx
RUN cd /gpx && zip -q EBC-2026-tracks.zip *.gpx

FROM nginx:1.27-alpine
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY index.html manifest.webmanifest sw.js og.jpg *.png /usr/share/nginx/html/
COPY img /usr/share/nginx/html/img
COPY pdf /usr/share/nginx/html/pdf
COPY vendor /usr/share/nginx/html/vendor
COPY --from=tracks /gpx /usr/share/nginx/html/gpx
RUN chmod -R a+rX /usr/share/nginx/html
