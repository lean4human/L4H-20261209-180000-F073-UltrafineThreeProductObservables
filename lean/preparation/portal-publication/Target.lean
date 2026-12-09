import Mathlib

open Matrix Finset
open scoped ComplexOrder Kronecker MatrixOrder

/-- A density matrix is positive semidefinite and has trace one. -/
def ThreeProductObservables.IsDensity {d : ℕ}
    (ρ : Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ) : Prop :=
  ρ.PosSemidef ∧ ρ.trace = 1

/-- Separable states are convex combinations of normalized product projectors. -/
def ThreeProductObservables.IsSeparable {m n : ℕ}
    (σ : Matrix (Fin m × Fin n) (Fin m × Fin n) ℂ) : Prop :=
  σ ∈ convexHull ℝ {τ | ∃ (a : Fin m → ℂ) (b : Fin n → ℂ),
    star a ⬝ᵥ a = 1 ∧ star b ⬝ᵥ b = 1 ∧
      (let v : Fin m × Fin n → ℂ := fun p => a p.1 * b p.2
       τ = vecMulVec v (star v))}

/-- Every joint expectation vector on the selected indices has a separable realization. -/
def ThreeProductObservables.IsUseless {d : ℕ} {ι : Type*}
    (obs : ι → Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ) (s : Finset ι) : Prop :=
  ∀ ρ, ThreeProductObservables.IsDensity ρ →
    ∃ σ, ThreeProductObservables.IsDensity σ ∧ ThreeProductObservables.IsSeparable σ ∧
      ∀ i ∈ s, trace (σ * obs i) = trace (ρ * obs i)

/-- Three product observables on two qutrits can detect entanglement jointly
while every pair admits a separable realization for every state. -/
def wishpool_target_prop : Prop :=
  ∃ a b : Fin 3 → Matrix (Fin 3) (Fin 3) ℂ,
    (∀ i, (a i).IsHermitian ∧ (b i).IsHermitian) ∧
    (∀ i j, i ≠ j → ThreeProductObservables.IsUseless (fun k => a k ⊗ₖ b k) {i, j}) ∧
    ¬ ThreeProductObservables.IsUseless (fun k => a k ⊗ₖ b k) univ
