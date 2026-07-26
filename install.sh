#!/bin/sh
# tesi-labels/install.sh — drop the pack into any repo. 🦜
#
# Copies:
#   .github/ISSUE_TEMPLATE/*         → <target>/.github/ISSUE_TEMPLATE/
#   .github/PULL_REQUEST_TEMPLATE.md → <target>/.github/
#   labels.yml                       → <target>/labels.yml
#   .github/workflows/sync-labels.yml (optional, with --with-workflow)
#
# Usage:
#   ./install.sh [target-repo-dir] [--with-workflow] [--force]
#
# Defaults to the current working directory as target.
# Refuses to overwrite existing files unless --force is passed.
#
# Andiamo, Mamma. 🦒

set -eu

TARGET="."
WITH_WORKFLOW=0
FORCE=0

# ── parse args (POSIX-friendly) ───────────────────────────────────────────────
for arg in "$@"; do
  case "$arg" in
    --with-workflow) WITH_WORKFLOW=1 ;;
    --force)         FORCE=1 ;;
    --help|-h)
      sed -n '2,20p' "$0"
      exit 0
      ;;
    -*)
      echo "❌ unknown flag: $arg" >&2
      exit 2
      ;;
    *)
      TARGET="$arg"
      ;;
  esac
done

# ── locate self (the pack lives next to this script) ──────────────────────────
SCRIPT_DIR=$(cd "$(dirname "$0")" && pwd)
if [ ! -d "$SCRIPT_DIR/.github/ISSUE_TEMPLATE" ]; then
  echo "❌ can't find pack contents at $SCRIPT_DIR/.github/ISSUE_TEMPLATE" >&2
  echo "   Run this script from inside the tesi-labels checkout." >&2
  exit 1
fi

# ── validate target ───────────────────────────────────────────────────────────
if [ ! -d "$TARGET" ]; then
  echo "❌ target directory does not exist: $TARGET" >&2
  exit 1
fi

TARGET_ABS=$(cd "$TARGET" && pwd)

echo "🦜 Tesi Labels installer"
echo "   Source : $SCRIPT_DIR"
echo "   Target : $TARGET_ABS"
echo ""

# ── copy helper: skip if exists unless --force ────────────────────────────────
copy_file() {
  src="$1"
  dst="$2"
  dst_dir=$(dirname "$dst")
  mkdir -p "$dst_dir"
  if [ -e "$dst" ] && [ "$FORCE" -eq 0 ]; then
    echo "   ⚠️  skip (exists): $dst  (use --force to overwrite)"
    return 0
  fi
  cp "$src" "$dst"
  echo "   ✅ wrote: $dst"
}

# ── issue templates ───────────────────────────────────────────────────────────
echo "📥 Installing issue templates…"
for f in "$SCRIPT_DIR/.github/ISSUE_TEMPLATE/"*; do
  base=$(basename "$f")
  copy_file "$f" "$TARGET_ABS/.github/ISSUE_TEMPLATE/$base"
done

# ── PR template ───────────────────────────────────────────────────────────────
echo "📥 Installing PR template…"
copy_file \
  "$SCRIPT_DIR/.github/PULL_REQUEST_TEMPLATE.md" \
  "$TARGET_ABS/.github/PULL_REQUEST_TEMPLATE.md"

# ── labels.yml ────────────────────────────────────────────────────────────────
echo "📥 Installing labels.yml…"
copy_file "$SCRIPT_DIR/labels.yml" "$TARGET_ABS/labels.yml"

# ── optional workflow ─────────────────────────────────────────────────────────
if [ "$WITH_WORKFLOW" -eq 1 ]; then
  echo "📥 Installing sync-labels workflow…"
  copy_file \
    "$SCRIPT_DIR/.github/workflows/sync-labels.yml" \
    "$TARGET_ABS/.github/workflows/sync-labels.yml"
fi

echo ""
echo "🎉 Bravo! Pack installed. Next steps:"
echo ""
echo "   1. Review the diff in $TARGET_ABS"
echo "   2. Commit:   git add .github/ labels.yml && git commit -m '[tesi] adopt tesi-labels 🦜'"
echo "   3. Push to main to trigger label sync (if you installed the workflow)"
echo ""
echo "   Mamma-approved. Andiamo! 🦒🦜"
