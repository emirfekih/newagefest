# New Age Festival

Site vitrine du festival, construit avec [Astro](https://astro.build).

```sh
npm install
npm run dev      # site local sur http://localhost:4321
npm run build    # site final dans dist/
```

- `src/pages/index.astro` : la page d'accueil
- `src/components/VideoFond.astro` : la vidéo plein écran et sa lecture automatique
- `src/components/Dates.astro` : les dates, en Aileron Bold
- `public/medias/` : vidéos, images d'attente et logo

La vidéo est muette, ce qui permet son lancement automatique dans Chrome et Safari.
Si le navigateur la bloque, l'image d'attente reste affichée et la lecture démarre
au premier contact avec la page. Elle ne se lance pas chez les visiteurs qui ont
demandé à leur appareil de réduire les animations.
