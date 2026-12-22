# Lean environment

This repository pins the formal-verification toolchain to:

- Lean: `leanprover/lean4:v4.15.0`
- Mathlib: Git tag `v4.15.0`
- Version manager: `elan` (installed by `leanprover/lean-action`)
- Build system: Lake

## Automated verification

The workflow `.github/workflows/lean-ci.yml` installs the pinned toolchain on a GitHub Actions runner, restores the Mathlib cache when available, and runs `lake build`.

The workflow is triggered by relevant changes to Lean sources or configuration, pull requests into `main`, and manual dispatch.

## Persistence and execution model

GitHub-hosted Actions runners are ephemeral. Lean is installed for each job; GitHub Actions caching can reuse downloaded toolchains and Lake build artifacts, but this is not a continuously running machine or a permanent interactive Lean shell.

The repository and workflow are persistent and can be triggered from any ChatGPT conversation with access to this GitHub integration. A genuinely persistent interactive Lean process would require a separately managed self-hosted runner or server.

## Isolation

This executor contains only public toolchain configuration and a trivial compilation smoke test. It does not contain private scientific source code, vacuum-leakage calculations, credentials, or research results.
