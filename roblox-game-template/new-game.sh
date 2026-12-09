#!/usr/bin/env bash
# Erstellt ein neues Roblox-Projekt (Obsidian-Vault + CLAUDE.md-Struktur) aus diesem Template.
#
# Nutzung:   ./new-game.sh "Mein Spiel" ../MeinSpiel
# Ergebnis:  Kopie des Templates, {{GAME_NAME}} und {{CREATED}} ersetzt, git init.
set -euo pipefail

if [[ $# -lt 2 ]]; then
  echo "Nutzung: $0 \"Spielname\" <zielordner>" >&2
  exit 1
fi

GAME_NAME="$1"
TARGET="$2"
TEMPLATE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TODAY="$(date +%Y-%m-%d)"

if [[ -e "$TARGET" ]]; then
  echo "Fehler: '$TARGET' existiert bereits." >&2
  exit 1
fi

mkdir -p "$TARGET"
cp -R "$TEMPLATE_DIR"/. "$TARGET"/
rm -rf "$TARGET/.git" "$TARGET/new-game.sh"

# Sonderzeichen im Namen für sed escapen (\, &, |)
NAME_ESC="$(printf '%s' "$GAME_NAME" | sed -e 's/[\\&|]/\\&/g')"

# Platzhalter ersetzen – die Obsidian-Vorlagen (99-Templates) nutzen nur {{title}}/{{date}} und bleiben unberührt.
find "$TARGET" -type f \( -name '*.md' -o -name '*.canvas' \) -not -path '*/.obsidian/*' -print0 |
  xargs -0 sed -i.bak -e "s|{{GAME_NAME}}|$NAME_ESC|g" -e "s|{{CREATED}}|$TODAY|g"
find "$TARGET" -name '*.bak' -type f -delete

# Projekt-README statt Template-README
cat > "$TARGET/README.md" <<EOF
# $GAME_NAME

Roblox-Spiel. Dieser Ordner ist Obsidian-Vault (Doku) und Rojo-Projekt (Code in \`src/\`).

- Einstieg Doku: \`00-Home/Home.md\`
- Regeln für Claude: \`CLAUDE.md\`
EOF

if command -v git >/dev/null 2>&1; then
  git -C "$TARGET" init -q
fi

echo "✔ Projekt '$GAME_NAME' angelegt in: $TARGET"
echo "  Nächste Schritte:"
echo "  1. Ordner in Obsidian als Vault öffnen"
echo "  2. CLAUDE.md: Pitch, Genre, Plattformen ausfüllen"
echo "  3. 01-Game-Design/GDD.md ausfüllen"
echo "  4. In Claude Code: /feature <erstes Feature>"
