import Mathlib

/-
  Minimal smoke test for the executor's pinned Lean/Mathlib environment.
  This file contains no vacuum_leakage scientific source or results.
-/

theorem executor_lean_smoke_test : (1 : Nat) + 1 = 2 := by
  norm_num
