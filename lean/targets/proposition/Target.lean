import Mathlib

/-
Copyright 2026 The Formal Conjectures Authors.
Licensed under the Apache License, Version 2.0.
https://www.apache.org/licenses/LICENSE-2.0

The counting and density definitions are adapted from FormalConjectures/ErdosProblems/1186.lean
at commit 9bc65daced6ad17f08f3fada894af359ce75c38b.
-/

open Filter

def prsMonoCount (k n : ℕ) (c : ℕ → Bool) : ℕ :=
  ((Finset.Icc 1 n ×ˢ Finset.Icc 1 n).filter fun p : ℕ × ℕ =>
    p.1 + (k - 1) * p.2 ≤ n ∧ ∀ i < k, c (p.1 + i * p.2) = c p.1).card

noncomputable def prsMinMonoCount (k n : ℕ) : ℕ :=
  sInf {m : ℕ | ∃ c : ℕ → Bool, prsMonoCount k n c = m}

noncomputable def prsDensity (k : ℕ) : ℝ :=
  atTop.liminf (fun n : ℕ ↦ (prsMinMonoCount k n : ℝ) / (n : ℝ) ^ 2)

def wishpool_target_prop : Prop :=
  prsDensity 3 = 117 / 2192
