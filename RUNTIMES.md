# Executor runtimes

The executor provides reproducible, separately tested runtime environments:

| Runtime | Pinned version | CI workflow | Smoke test |
|---|---:|---|---|
| Lean | 4.15.0 | `.github/workflows/lean-ci.yml` | `VacuumLeakageExecutor.lean` |
| Mathlib | 4.15.0 | Lean CI | Lake dependency |
| Python | 3.13.18 | `.github/workflows/python-ci.yml` | `tests/python_smoke_test.py` |
| Julia | 1.11.7 | `.github/workflows/julia-ci.yml` | `julia/smoke_test.jl` |

## Execution model

GitHub-hosted Actions runners are ephemeral. Each workflow installs its pinned runtime when a job starts, executes its smoke test, and then the runner is discarded. Workflow definitions and tests persist in this repository. This is repeatable automated execution, not a persistent interactive shell or an always-on Jupyter service.

## Scope and isolation

The runtime setup adds only public toolchain configuration and trivial smoke tests. It does not copy scientific source code, research datasets, credentials, or results from the canonical research repository.

## Adding scientific workloads

Add project-specific dependency manifests (for example, `requirements.txt` or `pyproject.toml` for Python, and `Project.toml` plus a committed `Manifest.toml` for Julia) when the actual workload and dependency versions are known. Avoid installing unpinned dependencies in scientific validation runs.
