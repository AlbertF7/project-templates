# Placeholder Tokens

This document is the authoritative reference for all placeholder tokens used
across templates in this repository. The generator script (Phase 3) performs
the replacements automatically when scaffolding a new project.

---

## Token Reference

| Token          | Description                              | Example        |
|----------------|------------------------------------------|----------------|
| `PROJECT_NAME` | Human-readable project name              | `My App`       |
| `PACKAGE_NAME` | npm package name (lowercase, hyphenated) | `my-app`       |
| `YEAR`         | Copyright year                           | `2026`         |

---

## Where Each Token Appears

### `PROJECT_NAME`

- `README.md` — top-level heading and quickstart `cd` command
- `README.md` — Structure section directory tree root
- Any source file that embeds the project title as a string

### `PACKAGE_NAME`

- `package.json` — `"name"` field
- `README.md` — License section attribution line
- Any source file that embeds the npm package identifier

### `YEAR`

- `LICENSE` — copyright year
- `README.md` — License section copyright line

---

## Rules

1. Every token used anywhere in a template must be listed in that template's
   `README.md` under a **Placeholders** section.
2. No template may be merged with unresolved placeholder tokens remaining in
   source files, `package.json`, or `LICENSE`.
3. Tokens are case-sensitive and must appear exactly as written above
   (all-caps, no surrounding punctuation beyond what the surrounding text
   requires).
4. The generator script is the only tool that performs replacements; do not
   hard-code project-specific values directly in template files.
