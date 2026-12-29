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
- `src/lib/chemin.ts` : adresse des vidéos (`DOSSIER_VIDEOS`), à changer pour les héberger ailleurs

La vidéo est muette, ce qui permet son lancement automatique dans Chrome et Safari.
Si le navigateur la bloque, l'image d'attente reste affichée et la lecture démarre
au premier contact avec la page. Elle ne se lance pas chez les visiteurs qui ont
demandé à leur appareil de réduire les animations, et n'est alors pas téléchargée.
Le bouton en bas à droite met la vidéo en pause ou la relance.

Les téléphones reçoivent une version 720p, verticale (`video-telephone.mp4`) ou
horizontale (`video-telephone-paysage.mp4`) ; les ordinateurs, `video-ordinateur.mp4`.

## Mise en ligne

Chaque envoi sur `main` publie le site sur GitHub Pages (`.github/workflows/publier.yml`) :
https://emirfekih.github.io/newagefest/

Chaque demande de modification (pull request) ouverte reçoit un aperçu, dont le lien est
ajouté en commentaire : `https://emirfekih.github.io/newagefest/apercu/pr-<numéro>/`.
L'aperçu suit la demande et disparaît quand elle est acceptée ou fermée. Ces liens sont
publics, mais masqués aux moteurs de recherche. Le site public change seulement quand la
demande est fusionnée dans `main`.

Pour changer d'adresse, modifier `site` et `base` dans `astro.config.mjs`.
Un autre hébergeur doit accepter les requêtes partielles (« Range ») sur les vidéos,
sinon Safari et les iPhone risquent de ne pas les lire. Les fichiers statiques de Cloudflare ne
semblent pas les gérer sans code supplémentaire.
