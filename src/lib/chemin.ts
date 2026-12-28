/** Adresse d'un fichier de `public/`, quel que soit le dossier où le site est publié. */
export const chemin = (fichier: string) =>
  `${import.meta.env.BASE_URL.replace(/\/$/, '')}/${fichier}`;

/** Dossier des vidéos. Pour les héberger ailleurs, mettre ici l'adresse complète (https://…). */
export const DOSSIER_VIDEOS = chemin('medias');
