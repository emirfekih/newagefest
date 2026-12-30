/** Adresse d'un fichier de `public/`, quel que soit le dossier où le site est publié. */
export const chemin = (fichier: string) =>
  `${import.meta.env.BASE_URL.replace(/\/$/, '')}/${fichier}`;

/** Dossier des vidéos, hébergées sur Cloudflare R2 (bucket relié à cette adresse). */
export const DOSSIER_VIDEOS = 'https://media.newagefestival.com';
