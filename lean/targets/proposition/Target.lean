import Mathlib

open scoped BigOperators
open Matrix Polynomial

/-- Alternating charge, with `j` the zero-based label corresponding to the source's `j+1`. -/
noncomputable def BarryKevrekidisVortexPolygon.charge (N : ℕ) (j : Fin N) : ℝ :=
  (-1 : ℝ) ^ (j.val + 2)

/-- The Cartesian point-vortex field with `b = 2` and `Ω = 1/2`. -/
noncomputable def BarryKevrekidisVortexPolygon.field (N : ℕ)
    (z : Fin N ⊕ Fin N → ℝ) : Fin N ⊕ Fin N → ℝ := fun p =>
  match p with
  | Sum.inl j =>
      -BarryKevrekidisVortexPolygon.charge N j * (1 / 2 : ℝ) * z (Sum.inr j) -
        ∑ k : Fin N, if k = j then 0 else
          BarryKevrekidisVortexPolygon.charge N k * (z (Sum.inr j) - z (Sum.inr k)) /
            ((z (Sum.inl j) - z (Sum.inl k)) ^ 2 +
              (z (Sum.inr j) - z (Sum.inr k)) ^ 2)
  | Sum.inr j =>
      BarryKevrekidisVortexPolygon.charge N j * (1 / 2 : ℝ) * z (Sum.inl j) +
        ∑ k : Fin N, if k = j then 0 else
          BarryKevrekidisVortexPolygon.charge N k * (z (Sum.inl j) - z (Sum.inl k)) /
            ((z (Sum.inl j) - z (Sum.inl k)) ^ 2 +
              (z (Sum.inr j) - z (Sum.inr k)) ^ 2)

/-- The regular unit `N`-gon in the source's cyclic order. -/
noncomputable def BarryKevrekidisVortexPolygon.polygon (N : ℕ) : Fin N ⊕ Fin N → ℝ := fun p =>
  match p with
  | Sum.inl j => Real.cos (2 * Real.pi * (j.val + 1 : ℝ) / N)
  | Sum.inr j => Real.sin (2 * Real.pi * (j.val + 1 : ℝ) / N)

/-- Cartesian Jacobian, defined by the partial derivative in each coordinate direction. -/
noncomputable def BarryKevrekidisVortexPolygon.jacobian (N : ℕ) :
    Matrix (Fin N ⊕ Fin N) (Fin N ⊕ Fin N) ℝ :=
  fun p q =>
    deriv (fun t : ℝ => BarryKevrekidisVortexPolygon.field N
      (BarryKevrekidisVortexPolygon.polygon N + t • Pi.single q 1) p) 0

/-- Barry and Kevrekidis, Conjecture 4.4 in arXiv:1306.1545v2. -/
def wishpool_target_prop : Prop :=
  ∀ m : ℕ, 3 ≤ m →
    (∀ x : ℝ, (BarryKevrekidisVortexPolygon.jacobian (2 * m)).charpoly.IsRoot x →
      (BarryKevrekidisVortexPolygon.jacobian (2 * m)).charpoly.IsRoot (-x)) ∧
      {x : ℝ | x ≠ 0 ∧ (BarryKevrekidisVortexPolygon.jacobian (2 * m)).charpoly.IsRoot x}.ncard =
        2 * (m - 2)
