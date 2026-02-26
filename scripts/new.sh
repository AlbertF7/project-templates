#!/usr/bin/env bash
# scripts/new.sh -- Scaffold a new project from a template.
#
# Usage:
#   ./scripts/new.sh <template> <destination> [--git]
#
# Arguments:
#   template     Path relative to templates/ (e.g. api-service/node-fastify-minimal)
#   destination  Directory to create for the new project
#
# Options:
#   --git        Run git init and create an initial commit in the destination
#   -h, --help   Show this help message

set -euo pipefail

# ---------------------------------------------------------------------------
# Helpers
# ---------------------------------------------------------------------------

usage() {
  grep '^#' "$0" | sed 's/^# \{0,1\}//'
  exit 1
}

die() {
  echo "Error: $*" >&2
  exit 1
}

# ---------------------------------------------------------------------------
# Resolve repo root (script lives in <root>/scripts/)
# ---------------------------------------------------------------------------

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
TEMPLATES_DIR="$REPO_ROOT/templates"

# ---------------------------------------------------------------------------
# Parse arguments
# ---------------------------------------------------------------------------

TEMPLATE=""
DEST=""
INIT_GIT=false

for arg in "$@"; do
  case "$arg" in
    --git)      INIT_GIT=true ;;
    -h|--help)  usage ;;
    -*)         die "Unknown option: $arg" ;;
    *)
      if [[ -z "$TEMPLATE" ]]; then
        TEMPLATE="$arg"
      elif [[ -z "$DEST" ]]; then
        DEST="$arg"
      else
        die "Unexpected argument: $arg"
      fi
      ;;
  esac
done

[[ -z "$TEMPLATE" || -z "$DEST" ]] && usage

TEMPLATE_DIR="$TEMPLATES_DIR/$TEMPLATE"

# ---------------------------------------------------------------------------
# Validate template exists
# ---------------------------------------------------------------------------

if [[ ! -d "$TEMPLATE_DIR" ]]; then
  echo "Error: template not found: templates/$TEMPLATE" >&2
  echo "" >&2
  if compgen -G "$TEMPLATES_DIR"/*/*/ > /dev/null 2>&1; then
    echo "Available templates:" >&2
    find "$TEMPLATES_DIR" -mindepth 2 -maxdepth 2 -type d \
      | sed "s|$TEMPLATES_DIR/||" \
      | sort >&2
  else
    echo "No templates found. See ROADMAP.md -- templates are added in Phase 6." >&2
  fi
  exit 1
fi

# ---------------------------------------------------------------------------
# Refuse to overwrite existing destination
# ---------------------------------------------------------------------------

[[ -e "$DEST" ]] && die "Destination already exists: $DEST
Choose a different path or remove it first."

# ---------------------------------------------------------------------------
# Collect placeholder values interactively
# ---------------------------------------------------------------------------

echo ""
echo "Scaffolding: templates/$TEMPLATE  ->  $DEST"
echo ""

read -rp "Project name  (PROJECT_NAME)  e.g. My Awesome App : " PROJECT_NAME
[[ -z "$PROJECT_NAME" ]] && die "Project name is required."

# Derive a safe default PACKAGE_NAME from PROJECT_NAME
DEFAULT_PKG=$(
  echo "$PROJECT_NAME" \
  | tr '[:upper:]' '[:lower:]' \
  | sed 's/[^a-z0-9]/-/g' \
  | sed 's/-\{2,\}/-/g' \
  | sed 's/^-//; s/-$//'
)

read -rp "Package name  (PACKAGE_NAME) [${DEFAULT_PKG}]: " PACKAGE_NAME
PACKAGE_NAME="${PACKAGE_NAME:-$DEFAULT_PKG}"

CURRENT_YEAR=$(date +%Y)
read -rp "Copyright year      (YEAR)    [${CURRENT_YEAR}]: " YEAR
YEAR="${YEAR:-$CURRENT_YEAR}"

# ---------------------------------------------------------------------------
# Copy template
# ---------------------------------------------------------------------------

echo ""
echo "Copying template..."
cp -r "$TEMPLATE_DIR" "$DEST"

# ---------------------------------------------------------------------------
# Replace placeholder tokens in all text files
# ---------------------------------------------------------------------------

echo "Replacing placeholder tokens..."

while IFS= read -r -d '' file; do
  # Skip binary files
  grep -qI '' "$file" || continue

  PROJECT_NAME="$PROJECT_NAME" \
  PACKAGE_NAME="$PACKAGE_NAME" \
  YEAR="$YEAR" \
  perl -i -pe '
    s/PROJECT_NAME/$ENV{PROJECT_NAME}/g;
    s/PACKAGE_NAME/$ENV{PACKAGE_NAME}/g;
    s/YEAR/$ENV{YEAR}/g;
  ' "$file"
done < <(find "$DEST" -type f -print0)

# ---------------------------------------------------------------------------
# Optional: git init
# ---------------------------------------------------------------------------

if [[ "$INIT_GIT" == true ]]; then
  echo "Initializing git repository..."
  git -C "$DEST" init -b main
  git -C "$DEST" add .
  git -C "$DEST" commit -m "Initial commit (scaffolded from template: $TEMPLATE)"
fi

# ---------------------------------------------------------------------------
# Done
# ---------------------------------------------------------------------------

echo ""
echo "Done! Project created at: $DEST"
echo ""
echo "Next steps:"
echo "  cd $DEST"
echo "  pnpm install"
echo "  pnpm dev"
echo ""
