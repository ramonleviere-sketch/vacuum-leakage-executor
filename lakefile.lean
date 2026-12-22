import Lake
open Lake DSL

package «vacuum-leakage-executor» where

require mathlib from git
  "https://github.com/leanprover-community/mathlib4" @ "v4.15.0"

lean_lib VacuumLeakageExecutor
