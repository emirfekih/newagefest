#!/usr/bin/env bash
# Construit le site public (dossier courant, branche main) puis un aperçu par
# demande de modification ouverte, le tout dans un seul dossier à publier.
#
#   assembler-site.sh <demandes.tsv> <dossier de sortie> <resultats.tsv>
#
# demandes.tsv : une ligne « numéro <tab> commit » par demande.
# Un aperçu qui ne se construit pas est ignoré : il ne bloque jamais le site public.
set -euo pipefail

demandes=$(realpath "$1")
sortie=$(realpath -m "$2")
resultats=$(realpath -m "$3")
base=/newagefest
travail=$(mktemp -d)

npm ci
npx astro build --outDir "$sortie"
: > "$resultats"

construire_apercu() {
  local numero=$1 commit=$2 source="$travail/source-$1" page="$travail/page-$1"
  git fetch --quiet --depth=1 origin "$commit" &&
    git worktree add --quiet --detach "$source" "$commit" &&
    (cd "$source" && npm ci && npx astro build --base "$base/apercu/pr-$numero" --outDir "$page") &&
    [ -f "$page/index.html" ] &&
    # Les aperçus ne doivent pas apparaître dans les moteurs de recherche.
    find "$page" -name '*.html' -exec \
      sed -i '0,/<head>/s//<head><meta name="robots" content="noindex, nofollow">/' {} + &&
    mkdir -p "$sortie/apercu" &&
    mv "$page" "$sortie/apercu/pr-$numero"
}

while IFS=$'\t' read -r numero commit <&3; do
  [ -n "$numero" ] || continue
  echo "::group::Aperçu de la demande $numero"
  if construire_apercu "$numero" "$commit"; then etat=ok; else etat=echec; fi
  echo "::endgroup::"
  [ "$etat" = ok ] || echo "::warning::L'aperçu de la demande $numero n'a pas pu être construit."
  printf '%s\t%s\t%s\n' "$numero" "$commit" "$etat" >> "$resultats"
  git worktree remove --force "$travail/source-$numero" 2>/dev/null || true
done 3< "$demandes"
