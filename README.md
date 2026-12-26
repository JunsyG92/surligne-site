# surligne-site

Site vitrine et téléchargement de Surligne : https://surligne.nmdapps.io

- `public/index.html` : la page, sans dépendance.
- `app/` : l'app compressée, découpée en morceaux de 40 Mo.
- `build.sh` : lancé par Vercel, recolle `public/Surligne.zip` et vérifie son empreinte.
- `vercel.json` : le téléchargement est réservé aux navigateurs Mac.

## Publier une nouvelle version

Sur le Mac, depuis ce dossier :

```sh
rm -f app/Surligne.zip*
ditto -c -k --keepParent /Applications/Surligne.app app/Surligne.zip
(cd app && shasum -a 256 Surligne.zip > Surligne.zip.sha256)
split -b 40000000 app/Surligne.zip app/Surligne.zip.part-
git add -A && git commit -m "Nouvelle version" && git push
```

Mettre aussi à jour le numéro de version et la configuration nécessaire dans `public/index.html`.

La version de macOS à annoncer est celle du moteur : `vtool -show-build /Applications/Surligne.app/Contents/Resources/surligne-helper` (ligne `minos`).
