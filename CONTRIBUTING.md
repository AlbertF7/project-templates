# Contributing to Project Templates Library

Thank you for your interest in contributing.

------------------------------------------------------------------------

## Naming Rules

Templates follow the format:

    templates/<project-type>/<stack>-<purpose>/

Example:

    templates/web-app/nextjs-minimal/
    templates/api-service/node-fastify-minimal/

Project types: `web-app`, `static-site`, `api-service`, `cli-tool`, `library-package`

------------------------------------------------------------------------

## Required Files Per Template

Every template submission must include:

-   `README.md` (see structure below)
-   `.gitignore`
-   `LICENSE` (Apache-2.0 recommended)
-   No unresolved placeholder tokens

------------------------------------------------------------------------

## Template README Structure

Each template README must include these sections in order:

1.  Purpose
2.  Stack
3.  Requirements
4.  Quickstart
5.  Scripts
6.  Structure overview

------------------------------------------------------------------------

## Placeholder Tokens

Use the following tokens where project-specific values belong.
They will be replaced by the generator script.

| Token | Description |
|---|---|
| `PROJECT_NAME` | Human-readable project name |
| `PACKAGE_NAME` | npm package name (lowercase, hyphenated) |
| `YEAR` | Copyright year |

All placeholder tokens used in a template must be listed in the
template's README.

------------------------------------------------------------------------

## Linting Expectations

-   Follow `.editorconfig` settings (UTF-8, LF, 2-space indent).
-   No trailing whitespace.
-   Final newline required in all files.

------------------------------------------------------------------------

## Pull Request Checklist

Before opening a pull request, verify:

-   [ ] Template boots successfully on a fresh clone
-   [ ] All required files are present
-   [ ] README follows the standard structure
-   [ ] No secrets or credentials committed
-   [ ] No unresolved placeholder tokens
-   [ ] Dependencies are minimal and justified
-   [ ] Naming follows `<stack>-<purpose>` convention

------------------------------------------------------------------------

## Code of Conduct

This project follows the [Contributor Covenant Code of Conduct](CODE_OF_CONDUCT.md).
By participating, you agree to uphold it.
