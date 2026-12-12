import Mathlib

open Set MeasureTheory

def wishpool_target_prop : Prop :=
  let edge (vertices : Fin 5 → ℂ) (i : Fin 5) : Set ℂ :=
    segment ℝ (vertices i) (vertices (i + 1))
  let admissible (vertices : Fin 5 → ℂ) (domain : Set ℂ) : Prop :=
    Function.Injective vertices ∧
    (∀ i : Fin 5, ¬ Collinear ℝ {vertices i, vertices (i + 1), vertices (i + 2)}) ∧
    (∀ i : Fin 5, edge vertices i ∩ edge vertices (i + 1) = {vertices (i + 1)}) ∧
    (∀ i j : Fin 5, i ≠ j → j ≠ i + 1 → i ≠ j + 1 →
      Disjoint (edge vertices i) (edge vertices j)) ∧
    (∀ i : Fin 5, dist (vertices i) (vertices (i + 1)) = dist (vertices 0) (vertices 1)) ∧
    IsOpen domain ∧ IsConnected domain ∧ Bornology.IsBounded domain ∧
    frontier domain = (⋃ i : Fin 5, edge vertices i) ∧ volume domain = 1
  let torsionalRigidity (domain : Set ℂ) : ℝ :=
    ⨅ f : {f : ℂ → ℂ // DifferentiableOn ℂ f domain ∧
        IntegrableOn (fun z => ‖f z‖ ^ 2) domain},
      ∫ z in domain, ‖(starRingEnd ℂ) z - f.1 z‖ ^ 2
  let regularVertices (radius : ℝ) (i : Fin 5) : ℂ :=
    let angle : ℝ := 2 * Real.pi * (i.val : ℝ) / 5
    (radius : ℂ) * Complex.exp ((angle : ℂ) * Complex.I)
  ∃ (radius : ℝ) (regularDomain : Set ℂ),
    0 < radius ∧ admissible (regularVertices radius) regularDomain ∧
    ∀ (vertices : Fin 5 → ℂ) (domain : Set ℂ),
      admissible vertices domain → torsionalRigidity domain ≤ torsionalRigidity regularDomain
