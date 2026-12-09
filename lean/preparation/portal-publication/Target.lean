import Mathlib

open scoped BigOperators

/-- The weighted second moment in the first-coordinate-zero representatives.
The weights are scaled by the cardinality. -/
def IosueMooneyEhrenbergGorshkov.WeightedDesign2 {d : ℕ}
    (X : Finset (Fin d → Real.Angle)) (w : (Fin d → Real.Angle) → ℝ) : Prop :=
  (∀ φ ∈ X, 0 ≤ w φ) ∧
    ∀ a₁ a₂ b₁ b₂ : Fin d,
      (((a₁ = b₁ ∧ a₂ = b₂) ∨ (a₁ = b₂ ∧ a₂ = b₁)) →
        ∑ φ ∈ X, (w φ : ℂ) *
          (Real.Angle.toCircle (φ a₁ + φ a₂ - φ b₁ - φ b₂) : ℂ) = X.card) ∧
      ((¬ ((a₁ = b₁ ∧ a₂ = b₂) ∨ (a₁ = b₂ ∧ a₂ = b₁))) →
        ∑ φ ∈ X, (w φ : ℂ) *
          (Real.Angle.toCircle (φ a₁ + φ a₂ - φ b₁ - φ b₂) : ℂ) = 0)

/-- The distinct-pair overlap condition in Eq. (25). -/
def IosueMooneyEhrenbergGorshkov.MUBOverlap {d : ℕ}
    (X : Finset (Fin d → Real.Angle)) : Prop :=
  ∀ φ ∈ X, ∀ θ ∈ X, φ ≠ θ →
    ‖∑ j, (Real.Angle.toCircle (φ j - θ j) : ℂ)‖ ^ 2 = 0 ∨
    ‖∑ j, (Real.Angle.toCircle (φ j - θ j) : ℂ)‖ ^ 2 = (d : ℝ)

/-- The subgroup conclusion of arXiv:2311.13479v3, Conjecture 4.9. -/
def wishpool_target_prop : Prop :=
  ∀ (d : ℕ) (hd : 0 < d) (X : Finset (Fin d → Real.Angle))
      (w : (Fin d → Real.Angle) → ℝ),
    (∀ φ ∈ X, φ ⟨0, hd⟩ = 0) →
    X.card = d ^ 2 →
    IosueMooneyEhrenbergGorshkov.WeightedDesign2 X w →
    IosueMooneyEhrenbergGorshkov.MUBOverlap X →
    ∃ H : AddSubgroup (Fin d → Real.Angle), (H : Set (Fin d → Real.Angle)) = ↑X
