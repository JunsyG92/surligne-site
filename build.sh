#!/bin/sh
# Recolle l'archive de l'app (GitHub refuse les fichiers de plus de 100 Mo) et vérifie qu'elle est intacte.
set -e
cat app/Surligne.zip.part-* > public/Surligne.zip
cd public
sha256sum -c ../app/Surligne.zip.sha256
