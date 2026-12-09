import Mathlib.Analysis.Matrix.HermitianFunctionalCalculus
import Mathlib.Analysis.Matrix.Order
import Mathlib.Analysis.SpecialFunctions.Log.Base

open scoped ComplexOrder

/-- Density matrices on a common finite-dimensional complex Hilbert space. -/
def liuIsState {n : ℕ} (ρ : Matrix (Fin n) (Fin n) ℂ) : Prop :=
  ρ.PosSemidef ∧ ρ.trace = 1

/-- Von Neumann entropy in bits, with the zero eigenvalues contributing zero. -/
noncomputable def liuVonNeumann2 {n : ℕ} (ρ : Matrix (Fin n) (Fin n) ℂ) : ℝ :=
  -(Matrix.trace (cfc (fun x : ℝ => x * Real.logb 2 x) ρ)).re

/-- The base-2 version of Definition 2.10 in arXiv:2303.01952v5. -/
noncomputable def liuQJS2 {n : ℕ} (ρ σ : Matrix (Fin n) (Fin n) ℂ) : ℝ :=
  liuVonNeumann2 ((1 / 2 : ℂ) • (ρ + σ)) - (liuVonNeumann2 ρ + liuVonNeumann2 σ) / 2

/-- Definition 3.1 in arXiv:2303.01952v5. The inverse square root is zero on the kernel. -/
noncomputable def liuQTD {n : ℕ} (ρ σ : Matrix (Fin n) (Fin n) ℂ) : ℝ :=
  let inverseSqrt := cfc (fun x : ℝ => x ^ (-(1 / 2 : ℝ))) (ρ + σ)
  (1 / 2 : ℝ) * (Matrix.trace ((ρ - σ) * inverseSqrt * (ρ - σ) * inverseSqrt)).re

/-- The lower inequality proposed in §1.3 and repeated in footnote 27. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (ρ σ : Matrix (Fin n) (Fin n) ℂ),
    liuIsState ρ → liuIsState σ → liuQTD ρ σ ^ 2 ≤ liuQJS2 ρ σ
