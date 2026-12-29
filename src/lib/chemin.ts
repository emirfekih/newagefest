/** Adresse d'un fichier de `public/`, quel que soit le dossier où le site est publié. */
export const chemin = (fichier: string) =>
  `${import.meta.env.BASE_URL.replace(/\/$/, '')}/${fichier}`;

/** Dossier des vidéos : Cloudflare R2 pour newagefest.com, `public/medias/` pour la démo. */
export const DOSSIER_VIDEOS =
  import.meta.env.SITE === 'https://newagefest.com'
    ? 'https://media.newagefest.com'
    : chemin('medias');
