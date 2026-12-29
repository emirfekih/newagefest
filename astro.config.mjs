import { defineConfig } from 'astro/config';

// Cloudflare définit WORKERS_CI pendant ses constructions : le site y prend sa
// vraie adresse. Partout ailleurs, c'est la démo sur GitHub Pages.
const surCloudflare = process.env.WORKERS_CI === '1';

export default defineConfig(
  surCloudflare
    ? { site: 'https://newagefest.com', base: '/' }
    : { site: 'https://emirfekih.github.io', base: '/newagefest' },
);
