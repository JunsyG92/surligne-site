# surligne-site

Site vitrine et téléchargement de Surligne : https://surligne.nmdapps.io

- `index.html` : la page, servie par GitHub Pages.
- L'app compressée est dans les [releases](https://github.com/JunsyG92/surligne-site/releases). Le bouton du site pointe toujours vers la dernière.

## Publier une nouvelle version

Sur le Mac :

```sh
ditto -c -k --keepParent /Applications/Surligne.app Surligne.zip
gh release create v1.3.2 Surligne.zip --title "Surligne 1.3.2" --repo JunsyG92/surligne-site
```

Le fichier doit toujours s'appeler `Surligne.zip`. Mettre aussi à jour le numéro de version et la configuration nécessaire dans `index.html`.

La version de macOS à annoncer est celle du moteur : `vtool -show-build /Applications/Surligne.app/Contents/Resources/surligne-helper` (ligne `minos`).
