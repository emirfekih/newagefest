# New Age Festival

Site vitrine du festival, construit avec [Astro](https://astro.build).

```sh
npm install
npm run dev      # site local sur http://localhost:4321
npm run build    # site final dans dist/
```

- `src/pages/index.astro` : la page d'accueil
- `src/components/VideoFond.astro` : la vidéo plein écran et sa lecture automatique
- `src/components/CarteDates.astro` : la carte des dates, que le visiteur peut déplacer
- `public/medias/` : images d'attente et logo ; `partage.jpg` est l'image affichée quand on partage le lien
- `src/lib/chemin.ts` : adresse des vidéos (`DOSSIER_VIDEOS`)
- `astro.config.mjs` : adresse du site
- `wrangler.jsonc` : réglages Cloudflare

La vidéo est muette, ce qui permet son lancement automatique dans Chrome et Safari.
Si le navigateur la bloque, l'image d'attente reste affichée et la lecture démarre
au premier contact avec la page. Elle ne se lance pas chez les visiteurs qui ont
demandé à leur appareil de réduire les animations, et n'est alors pas téléchargée.

Les téléphones reçoivent une version 720p, verticale (`video-telephone.mp4`) ou
horizontale (`video-telephone-paysage.mp4`) ; les ordinateurs, `video-ordinateur.mp4`.

## Mise en ligne

Site officiel : https://newagefestival.com/

Chaque envoi sur `main` est construit et publié par Cloudflare (Workers), selon
`wrangler.jsonc`. Le nom de domaine se règle dans le tableau de bord Cloudflare.

Chaque demande de modification (pull request) reçoit un aperçu, dont le lien est ajouté
en commentaire par Cloudflare. Ces liens sont publics, mais masqués aux moteurs de recherche.

## Vidéos

Les vidéos ne sont pas dans ce dépôt : elles sont dans un bucket Cloudflare R2, relié à
https://media.newagefestival.com/. Safari et les iPhone ont besoin des requêtes partielles
(« Range »), que R2 accepte.

Pour changer une vidéo, l'envoyer dans le bucket sous un nouveau nom, puis mettre ce nom
dans `src/components/VideoFond.astro`. Sous le même nom, l'ancienne vidéo peut rester
affichée quelques heures chez les visiteurs.
