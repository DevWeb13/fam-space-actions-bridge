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
    git fetch origin maintenance/camping-publication
    current="$(git rev-parse "origin/maintenance/camping-publication:$request")"
    marker="$(git show "origin/maintenance/camping-publication:$request")"
    if [ "$event" = push ]; then
      [ "$(git rev-parse "$commit:$request")" = "$current" ] || exit 0
      if [ "$marker" = '# Ready' ]; then
        # Première phase préparée par le bridge à l’intégration, pas par ChatGPT.
        git show "origin/maintenance/camping-publication:$runtime" | grep -Fxq '<!-- camping:prepare -->' || exit 0
        operation=prepare
      else
        # Le fichier est une donnée Markdown, jamais une commande.
        git show "origin/maintenance/camping-publication:$request" > "$RUNNER_TEMP/camping-input.md"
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
      git fetch origin maintenance/camping-publication
      [ "$(git rev-parse "origin/maintenance/camping-publication:$request")" = "$expected" ] ||
        { echo "::notice::La requête Camping a changé, ne rien écraser."; exit 0; }
      git checkout -B camping-relay-state origin/maintenance/camping-publication
      cp "$RUNNER_TEMP/camping-runtime.md" "$runtime"
      archive=""
      if [ "$result" = failure ]; then
        printf '\n> Passage refusé ou interrompu. La requête est archivée sur cette branche pour diagnostic et reprise. Aucune publication.\n' >> "$runtime"
        if [ "$(cat "$request")" != '# Ready' ]; then
          [[ "$expected" =~ ^[0-9a-f]{40,64}$ ]] || exit 1
          mkdir -p camping-failed-requests
          archive="camping-failed-requests/$expected.md"
          if [ ! -e "$archive" ]; then cp -- "$request" "$archive"; fi
        fi
      fi
      printf '# Ready\n' > "$request"
      git add -- "$runtime" "$request"
      if [ -n "$archive" ]; then git add -- "$archive"; fi
      git diff --cached --quiet && exit 0
      git commit -m "camping: actualiser le passage [skip ci]"
      git push origin HEAD:maintenance/camping-publication && exit 0
    done
    echo "::error::Impossible d’actualiser le relais Camping sans écraser d’autres changements."
    exit 1
    ;;
  *) exit 1 ;;
esac
