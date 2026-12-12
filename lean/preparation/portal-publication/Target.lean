import Mathlib

open MeasureTheory Set Filter
open scoped BigOperators ENNReal

noncomputable abbrev CauchyCornerHilbert := Lp ℂ 2 (volume : Measure ℝ)

abbrev CauchyCornerOperator := CauchyCornerHilbert →L[ℂ] CauchyCornerHilbert

noncomputable def cauchyKernelPairing (K : ℝ → ℝ → ℂ)
    (f g : CauchyCornerHilbert) : ℂ :=
  ∫ x : ℝ, star (g x) * (∫ y : ℝ, K x y * f y)

def cauchyRepresents (K : ℝ → ℝ → ℂ) (T : CauchyCornerOperator) : Prop :=
  ∀ f g : CauchyCornerHilbert, inner ℂ g (T f) = cauchyKernelPairing K f g

def cauchyTraceSums (pairing : CauchyCornerHilbert → CauchyCornerHilbert → ℂ) : Set ℝ :=
  {r | ∃ (n : ℕ) (input output : Fin n → CauchyCornerHilbert),
    Orthonormal ℂ input ∧ Orthonormal ℂ output ∧
      (∑ j, ‖pairing (input j) (output j)‖) = r}

def cauchyIsTraceClass (T : CauchyCornerOperator) : Prop :=
  BddAbove (cauchyTraceSums (fun f g => inner ℂ g (T f)))

noncomputable def cauchyFullTraceNorm (T : CauchyCornerOperator) : ℝ :=
  sSup (cauchyTraceSums (fun f g => inner ℂ g (T f)))

noncomputable def cauchyOnRectangle (left right : Set ℝ) (K : ℝ → ℝ → ℂ)
    (x y : ℝ) : ℂ :=
  left.indicator (fun u => right.indicator (K u) y) x

noncomputable def cauchyBlochFrequency (b θ : ℝ) (j : ℤ) : ℝ :=
  (θ + 2 * Real.pi * (j : ℝ)) / b

noncomputable def cauchyBlochKernel (b θ : ℝ) : ℝ → ℝ → ℂ :=
  cauchyOnRectangle (Ioo 0 b) (Ioo 0 b) (fun x y =>
    ((2 * Real.pi / b : ℝ) : ℂ) *
      (∑' j : ℤ,
        let ξ := cauchyBlochFrequency b θ j
        if 0 < ξ then
          Complex.exp (-(ξ : ℂ)) *
            Complex.exp (Complex.I * (ξ : ℂ) * ((x : ℂ) - (y : ℂ)))
        else 0) -
      (1 - Complex.I * ((x : ℂ) - (y : ℂ)))⁻¹)

def wishpool_target_prop : Prop :=
  ∃ C : ℝ, 0 ≤ C ∧ ∀ (b θ : ℝ), 1 ≤ b →
    ∃ T : CauchyCornerOperator,
      cauchyRepresents (cauchyBlochKernel b θ) T ∧
        cauchyIsTraceClass T ∧
        |cauchyFullTraceNorm T - Real.log (1 + b)| ≤ C
