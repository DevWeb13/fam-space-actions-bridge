#!/usr/bin/env bash
set -euo pipefail

request="camping-request.md"
runtime="camping-runtime.md"
mode="${1:?Action relais manquante}"

case "$mode" in
  request)
    commit="${2:?Commit de requête manquant}"
    event="${3:?Événement manquant}"
    operation="${4:-}"
    git fetch origin main
    current="$(git rev-parse "origin/main:$request")"
    marker="$(git show "origin/main:$request")"
    if [ "$event" = push ]; then
      [ "$(git rev-parse "$commit:$request")" = "$current" ] || exit 0
      if [ "$marker" = '# Ready' ]; then
        # Première phase préparée par le bridge à l’intégration, pas par ChatGPT.
        git show "origin/main:$runtime" | grep -Fxq '<!-- camping:prepare -->' || exit 0
        operation=prepare
      else
        # Le fichier est une donnée Markdown, jamais une commande.
        git show "origin/main:$request" > "$RUNNER_TEMP/camping-input.md"
        operation=advance
      fi
    else
      [ "$event" = workflow_dispatch ] || exit 1
      [ "$marker" = '# Ready' ] || { echo "::error::Une requête Camping est en cours."; exit 1; }
      case "$operation" in prepare|finalize) ;; *) exit 1 ;; esac
    fi
    printf 'operation=%s\nblob=%s\n' "$operation" "$current" >> "$GITHUB_OUTPUT"
    ;;
  sync)
    expected="${2:?Version de requête manquante}"
    result="${3:?Résultat manquant}"
    git config user.name "github-actions[bot]"
    git config user.email "41898282+github-actions[bot]@users.noreply.github.com"
    for attempt in 1 2 3; do
      git fetch origin main
      [ "$(git rev-parse "origin/main:$request")" = "$expected" ] ||
        { echo "::notice::La requête Camping a changé, ne rien écraser."; exit 0; }
      git checkout -B camping-relay-state origin/main
      cp "$RUNNER_TEMP/camping-runtime.md" "$runtime"
      if [ "$result" = failure ]; then
        printf '\n> Le dernier passage a été refusé. Consulte le journal Publication Camping avant de réessayer la phase affichée.\n' >> "$runtime"
      fi
      printf '# Ready\n' > "$request"
      git add -- "$runtime" "$request"
      git diff --cached --quiet && exit 0
      git commit -m "camping: actualiser le passage"
      git push origin HEAD:main && exit 0
    done
    echo "::error::Impossible d’actualiser le relais Camping sans écraser d’autres changements."
    exit 1
    ;;
  *) exit 1 ;;
esac
