#!/usr/bin/env bash
# scripts/validate.sh -- Validate templates in this repository.
#
# Usage:
#   ./scripts/validate.sh [template]
#   ./scripts/validate.sh -h | --help
#
# Arguments:
#   template  Optional path relative to templates/ (e.g. api-service/node-fastify-minimal).
#             If omitted, every template under templates/ is validated.
#
# Checks performed per template:
#   1. Naming conventions  -- type and stack-purpose format
#   2. Required files      -- README.md, .gitignore, LICENSE; README sections
#   3. Placeholder tokens  -- standard tokens present in expected locations
#   4. Secrets             -- private keys, known API key patterns, committed .env
#
# Exit codes:
#   0  All checks passed
#   1  One or more violations found

set -euo pipefail

# ---------------------------------------------------------------------------
# Helpers
# ---------------------------------------------------------------------------

usage() {
  grep '^#' "$0" | sed 's/^# \{0,1\}//'
  exit 1
}

ERRORS=0

fail() {
  echo "  FAIL  $*" >&2
  ERRORS=$((ERRORS + 1))
}

pass() {
  echo "  ok    $*"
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

for arg in "$@"; do
  case "$arg" in
    -h|--help) usage ;;
    -*) echo "Error: unknown option: $arg" >&2; usage ;;
  esac
done

# ---------------------------------------------------------------------------
# Collect templates to validate
# ---------------------------------------------------------------------------

if [[ $# -gt 0 ]]; then
  TARGET="$TEMPLATES_DIR/$1"
  if [[ ! -d "$TARGET" ]]; then
    echo "Error: template not found: templates/$1" >&2
    exit 1
  fi
  TEMPLATE_DIRS=("$TARGET")
else
  mapfile -t TEMPLATE_DIRS < <(find "$TEMPLATES_DIR" -mindepth 2 -maxdepth 2 -type d 2>/dev/null | sort)
fi

if [[ ${#TEMPLATE_DIRS[@]} -eq 0 ]]; then
  echo "No templates found under templates/. Nothing to validate."
  exit 0
fi

# ---------------------------------------------------------------------------
# Valid naming components
# ---------------------------------------------------------------------------

VALID_TYPES=("web-app" "static-site" "api-service" "cli-tool" "library-package")

is_valid_type() {
  local t="$1"
  for v in "${VALID_TYPES[@]}"; do
    [[ "$t" == "$v" ]] && return 0
  done
  return 1
}

# ---------------------------------------------------------------------------
# 1. Naming conventions
# ---------------------------------------------------------------------------

check_naming() {
  local template_dir="$1"
  local rel="${template_dir#"$TEMPLATES_DIR/"}"
  local type="${rel%%/*}"
  local name="${rel##*/}"

  if is_valid_type "$type"; then
    pass "naming: type '$type' is valid"
  else
    fail "naming: unknown type '$type' (valid: ${VALID_TYPES[*]})"
  fi

  if [[ "$name" =~ ^[a-z0-9]+(-[a-z0-9]+)*$ ]]; then
    pass "naming: template name '$name' follows convention"
  else
    fail "naming: '$name' must be lowercase alphanumeric with hyphens (e.g. node-fastify-minimal)"
  fi
}

# ---------------------------------------------------------------------------
# 2. Required files and README structure
# ---------------------------------------------------------------------------

README_SECTIONS=("Purpose" "Stack" "Requirements" "Quickstart" "Scripts" "Structure")

check_required_files() {
  local template_dir="$1"

  for f in README.md .gitignore LICENSE; do
    if [[ -f "$template_dir/$f" ]]; then
      pass "files: $f present"
    else
      fail "files: $f is missing"
    fi
  done

  local readme="$template_dir/README.md"
  if [[ -f "$readme" ]]; then
    for section in "${README_SECTIONS[@]}"; do
      if grep -qiE "^#{1,6}[[:space:]]+${section}" "$readme"; then
        pass "readme: '$section' section present"
      else
        fail "readme: '$section' section missing from README.md"
      fi
    done
  fi
}

# ---------------------------------------------------------------------------
# 3. Placeholder token usage
#
# Templates must use the standard tokens in expected locations rather than
# hardcoded project-specific values. Checks:
#   - README.md    contains PROJECT_NAME
#   - LICENSE      contains YEAR
#   - package.json "name" field contains PACKAGE_NAME (when file exists)
# ---------------------------------------------------------------------------

check_placeholders() {
  local template_dir="$1"

  if [[ -f "$template_dir/README.md" ]]; then
    if grep -q 'PROJECT_NAME' "$template_dir/README.md"; then
      pass "placeholders: README.md uses PROJECT_NAME"
    else
      fail "placeholders: README.md missing PROJECT_NAME token"
    fi
  fi

  if [[ -f "$template_dir/LICENSE" ]]; then
    if grep -q 'YEAR' "$template_dir/LICENSE"; then
      pass "placeholders: LICENSE uses YEAR"
    else
      fail "placeholders: LICENSE missing YEAR token (do not hardcode the year)"
    fi
  fi

  if [[ -f "$template_dir/package.json" ]]; then
    if grep -qE '"name"[[:space:]]*:[[:space:]]*"[^"]*PACKAGE_NAME[^"]*"' "$template_dir/package.json"; then
      pass "placeholders: package.json name uses PACKAGE_NAME"
    else
      fail "placeholders: package.json \"name\" field must use PACKAGE_NAME token"
    fi
  fi
}

# ---------------------------------------------------------------------------
# 4. Secrets detection
# ---------------------------------------------------------------------------

check_secrets() {
  local template_dir="$1"
  local found=false

  while IFS= read -r -d '' file; do
    # Skip binary files
    grep -qI '' "$file" || continue

    local rel="${file#"$template_dir/"}"

    if grep -qE '-----BEGIN (RSA |EC |DSA |OPENSSH )?PRIVATE KEY' "$file"; then
      fail "secrets: private key found in $rel"
      found=true
    fi

    if grep -qE '\bAKIA[0-9A-Z]{16}\b' "$file"; then
      fail "secrets: AWS access key ID found in $rel"
      found=true
    fi

    if grep -qE '\bghp_[0-9A-Za-z]{36}\b' "$file"; then
      fail "secrets: GitHub personal access token found in $rel"
      found=true
    fi

    # Hardcoded credentials assigned to common secret variable names
    if grep -qiE '(api_?key|secret|password|token)[[:space:]]*[:=][[:space:]]*"[A-Za-z0-9+/]{20,}"' "$file"; then
      fail "secrets: possible hardcoded credential in $rel"
      found=true
    fi

    # Committed .env files (not .env.example / .env.sample / .env.local)
    if [[ "$(basename "$file")" == ".env" ]]; then
      fail "secrets: .env file committed at $rel"
      found=true
    fi
  done < <(find "$template_dir" -type f -print0)

  if [[ "$found" == false ]]; then
    pass "secrets: no obvious secrets detected"
  fi
}

# ---------------------------------------------------------------------------
# Run all checks for each template
# ---------------------------------------------------------------------------

for template_dir in "${TEMPLATE_DIRS[@]}"; do
  rel="${template_dir#"$TEMPLATES_DIR/"}"
  echo ""
  echo "==> templates/$rel"
  check_naming         "$template_dir"
  check_required_files "$template_dir"
  check_placeholders   "$template_dir"
  check_secrets        "$template_dir"
done

# ---------------------------------------------------------------------------
# Summary
# ---------------------------------------------------------------------------

TOTAL="${#TEMPLATE_DIRS[@]}"
echo ""
echo "------------------------------------------------------------------------"
if [[ $ERRORS -eq 0 ]]; then
  echo "All checks passed ($TOTAL template(s) validated)."
  exit 0
else
  echo "$ERRORS violation(s) found across $TOTAL template(s)." >&2
  exit 1
fi
