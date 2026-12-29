# New Age Festival

Site vitrine du festival, construit avec [Astro](https://astro.build).

```sh
npm install
npm run dev      # site local sur http://localhost:4321/newagefest
npm run build    # site final dans dist/
```

- `src/pages/index.astro` : la page d'accueil
- `src/components/VideoFond.astro` : la vidéo plein écran et sa lecture automatique
- `src/components/CarteDates.astro` : la carte des dates, que le visiteur peut déplacer
- `public/medias/` : vidéos, images d'attente et logo ; `partage.jpg` est l'image affichée quand on partage le lien
- `src/lib/chemin.ts` : adresse des vidéos (`DOSSIER_VIDEOS`)
- `astro.config.mjs` : adresse du site, selon l'endroit où il est construit
- `wrangler.jsonc` : réglages Cloudflare

La vidéo est muette, ce qui permet son lancement automatique dans Chrome et Safari.
Si le navigateur la bloque, l'image d'attente reste affichée et la lecture démarre
au premier contact avec la page. Elle ne se lance pas chez les visiteurs qui ont
demandé à leur appareil de réduire les animations, et n'est alors pas téléchargée.

Les téléphones reçoivent une version 720p, verticale (`video-telephone.mp4`) ou
horizontale (`video-telephone-paysage.mp4`) ; les ordinateurs, `video-ordinateur.mp4`.

## Mise en ligne

Le site est en cours de déménagement vers Cloudflare. Le même code produit deux versions :

| | Démo | Site officiel |
| --- | --- | --- |
| Adresse | https://emirfekih.github.io/newagefest/ | https://newagefest.com/ |
| Publiée par | GitHub (`.github/workflows/publier.yml`) | Cloudflare (Workers) |
| Vidéos | `public/medias/` | Cloudflare R2, https://media.newagefest.com/ |

Chaque envoi sur `main` publie le site. Pour construire la version officielle sur son
ordinateur : `WORKERS_CI=1 npm run build`.

Changer une vidéo demande donc de remplacer le fichier dans `public/medias/` **et** dans
le bucket R2, sous le même nom. Les vidéos sont sur R2 parce que Safari et les iPhone ont
besoin des requêtes partielles (« Range »), que R2 accepte.

Chaque demande de modification (pull request) ouverte reçoit un aperçu, dont le lien est
ajouté en commentaire : `https://emirfekih.github.io/newagefest/apercu/pr-<numéro>/`.
L'aperçu suit la demande et disparaît quand elle est acceptée ou fermée. Ces liens sont
publics, mais masqués aux moteurs de recherche.
