# Project Templates Library

A curated monorepo of minimal, production-conscious project templates
organized by project type. Focused on open standards, clarity, and
reproducibility.

------------------------------------------------------------------------

## Goals

-   Provide a fast, consistent "start here" for new projects.
-   Reduce setup drift across projects.
-   Maintain open-source, vendor-neutral standards.
-   Keep templates minimal, composable, and purpose-driven.

------------------------------------------------------------------------

## What This Is Not

-   Not a framework.
-   Not a scaffolding competitor.
-   Not enterprise policy software.
-   A clean baseline library of thoughtfully structured starters.

------------------------------------------------------------------------

## Repository Structure

    project-templates/
      templates/
        web-app/
        static-site/
        api-service/
        cli-tool/
        library-package/
      standards/
      scripts/
      README.md

------------------------------------------------------------------------

## Scope

Initial release: 3--5 high-quality starters only.

1.  static-site/html-minimal
2.  web-app/nextjs-minimal
3.  api-service/node-fastify-minimal
4.  cli-tool/node-ts-cli
5.  library-package/ts-package

Not included initially:

-   Experimental templates
-   Organization-specific integrations
-   Complex auth presets
-   Database-heavy variants

------------------------------------------------------------------------

## Template Taxonomy

Templates are organized by:

1.  **Project Type**
    -   web-app
    -   static-site
    -   api-service
    -   cli-tool
    -   library-package
2.  **Stack**
    -   nextjs
    -   node-fastify
    -   html
    -   node-ts-cli
    -   ts-package
3.  **Purpose**
    -   minimal
    -   auth
    -   dashboard
    -   cli
    -   package

Folder naming format:

    <stack>-<purpose>

Example:

    templates/web-app/nextjs-minimal/
    templates/api-service/node-fastify-minimal/

------------------------------------------------------------------------

## Cross-Template Standards

Root repository MUST include:

-   .editorconfig (applies to the repo, not copied into templates)
-   LICENSE
-   CONTRIBUTING.md
-   CODE_OF_CONDUCT.md

Each template MUST include:

-   README.md
-   .gitignore
-   LICENSE (Apache-2.0 recommended; required for portability when copied)
-   Placeholder tokens documented

Optional but recommended per template:

-   .env.example
-   CI configuration
-   Lint/format tooling

------------------------------------------------------------------------

## Standard Commands (Node Templates)

-   pnpm dev
-   pnpm build
-   pnpm test
-   pnpm lint
-   pnpm format

------------------------------------------------------------------------

## Template README Structure

Each template README must include:

1.  Purpose
2.  Stack
3.  Requirements
4.  Quickstart
5.  Scripts
6.  Structure overview

------------------------------------------------------------------------

## Contribution Model

CONTRIBUTING.md must define:

-   Naming rules
-   Required files in each template
-   Linting expectations
-   Placeholder usage
-   Template quality checklist

Pull request requirements:

-   Template boots successfully
-   README follows standard structure
-   No secrets committed
-   Minimal dependencies

------------------------------------------------------------------------

## Security & Secrets

-   Never commit secrets.
-   Use `.env.example` when environment variables are required.
-   Ignore `.env` and similar secret files.

------------------------------------------------------------------------

## Versioning

Each template tracks its own version via:

-   A version field in the template README
-   Or a `template.json` file

Breaking changes must be documented clearly. Semantic versioning applies
for significant template changes.

------------------------------------------------------------------------

## Governance

-   No rigid enterprise upgrade paths.
-   No mandatory cross-template dependency syncing.
-   Clear changelog per template.
-   Lightweight process -- prioritize real-world usage over process overhead.

------------------------------------------------------------------------

## Design Principles

1.  Minimal but complete.
2.  Opinionated only where clarity improves usability.
3.  No corporate or vendor lock-in assumptions.
4.  Portable across Linux, macOS, Windows.
5.  Maintainable by independent contributors.

------------------------------------------------------------------------

## License

Apache License 2.0 (recommended for permissive open-source usage with
patent protection). MIT is an acceptable alternative if maximum
permissiveness is preferred.

© 2026
