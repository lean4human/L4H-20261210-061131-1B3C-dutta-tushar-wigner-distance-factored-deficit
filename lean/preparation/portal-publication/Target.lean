import Mathlib

open scoped Kronecker ComplexOrder

abbrev WignerDeficit.QubitMatrix := Matrix (Fin 2) (Fin 2) ℂ
abbrev WignerDeficit.TwoQubitMatrix := Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ
abbrev WignerDeficit.PhasePoint := Fin 2 × Fin 2

inductive WignerDeficit.Pauli
  | I | X | Y | Z

def WignerDeficit.pauliX : WignerDeficit.QubitMatrix := !![0, 1; 1, 0]
def WignerDeficit.pauliZ : WignerDeficit.QubitMatrix := !![1, 0; 0, -1]

noncomputable def WignerDeficit.pauliMatrix : WignerDeficit.Pauli → WignerDeficit.QubitMatrix
  | .I => 1
  | .X => WignerDeficit.pauliX
  | .Y => Complex.I • (WignerDeficit.pauliX * WignerDeficit.pauliZ)
  | .Z => WignerDeficit.pauliZ

def WignerDeficit.IsDensity (ρ : WignerDeficit.QubitMatrix) : Prop :=
  ρ.PosSemidef ∧ ρ.trace = 1

noncomputable def WignerDeficit.bloch (ρ : WignerDeficit.QubitMatrix)
    (p : WignerDeficit.Pauli) : ℝ :=
  (ρ * WignerDeficit.pauliMatrix p).trace.re

noncomputable def WignerDeficit.phasePoint (a : WignerDeficit.PhasePoint) :
    WignerDeficit.QubitMatrix :=
  (1 / 2 : ℂ) • (1 + ((-1 : ℂ) ^ (a.2 : ℕ)) • WignerDeficit.pauliMatrix .X +
    ((-1 : ℂ) ^ ((a.1 : ℕ) + (a.2 : ℕ))) • WignerDeficit.pauliMatrix .Y +
    ((-1 : ℂ) ^ (a.1 : ℕ)) • WignerDeficit.pauliMatrix .Z)

noncomputable def WignerDeficit.phasePointTwo
    (a : WignerDeficit.PhasePoint × WignerDeficit.PhasePoint) : WignerDeficit.TwoQubitMatrix :=
  WignerDeficit.phasePoint a.1 ⊗ₖ WignerDeficit.phasePoint a.2

noncomputable def WignerDeficit.Wigner {ι α : Type*} [Fintype ι]
    (A : α → Matrix ι ι ℂ) (ρ : Matrix ι ι ℂ) : α → ℝ :=
  fun a => (ρ * A a).trace.re / Fintype.card ι

def WignerDeficit.pauliOne : Set WignerDeficit.QubitMatrix :=
  {P | ∃ c ∈ ({1, -1, Complex.I, -Complex.I} : Set ℂ), ∃ p : WignerDeficit.Pauli,
    P = c • WignerDeficit.pauliMatrix p}

def WignerDeficit.pauliTwo : Set WignerDeficit.TwoQubitMatrix :=
  {P | ∃ c ∈ ({1, -1, Complex.I, -Complex.I} : Set ℂ), ∃ p q : WignerDeficit.Pauli,
    P = c • (WignerDeficit.pauliMatrix p ⊗ₖ WignerDeficit.pauliMatrix q)}

/-- Projectors onto the common +1 eigenspaces of abelian Pauli subgroups of order 2^n. -/
def WignerDeficit.Stab {ι : Type*} [Fintype ι] [DecidableEq ι]
    (P : Set (Matrix ι ι ℂ)) : Set (Matrix ι ι ℂ) :=
  {ρ | ∃ (S : Subgroup (Matrix.unitaryGroup ι ℂ)) (ψ : ι → ℂ),
    (∀ g : S, (g.val.val : Matrix ι ι ℂ) ∈ P) ∧
    Nat.card S = Fintype.card ι ∧
    (∀ g h : S, g * h = h * g) ∧
    (∑ i, ‖ψ i‖ ^ 2) = 1 ∧
    (∀ v : ι → ℂ, (∀ g : S, Matrix.mulVec (g.val.val : Matrix ι ι ℂ) v = v) ↔
      ∃ c : ℂ, v = c • ψ) ∧
    ρ = Matrix.vecMulVec ψ (star ψ)}

def WignerDeficit.Wfree {ι α : Type*} [Fintype ι] [DecidableEq ι]
    (A : α → Matrix ι ι ℂ) (P : Set (Matrix ι ι ℂ)) : Set (α → ℝ) :=
  convexHull ℝ (WignerDeficit.Wigner A '' WignerDeficit.Stab P)

noncomputable def WignerDeficit.COne (ρ : WignerDeficit.QubitMatrix) : ℝ :=
  Metric.infDist (WithLp.toLp 1 (WignerDeficit.Wigner WignerDeficit.phasePoint ρ))
    (WithLp.toLp 1 '' WignerDeficit.Wfree WignerDeficit.phasePoint WignerDeficit.pauliOne)

noncomputable def WignerDeficit.CTwo (ρ : WignerDeficit.TwoQubitMatrix) : ℝ :=
  Metric.infDist (WithLp.toLp 1 (WignerDeficit.Wigner WignerDeficit.phasePointTwo ρ))
    (WithLp.toLp 1 '' WignerDeficit.Wfree WignerDeficit.phasePointTwo WignerDeficit.pauliTwo)

noncomputable def WignerDeficit.deficit (ρ σ : WignerDeficit.QubitMatrix) : ℝ :=
  (1 + WignerDeficit.COne ρ) * (1 + WignerDeficit.COne σ) - 1 -
    WignerDeficit.CTwo (ρ ⊗ₖ σ)

/-- The three absolute Pauli expectations of a qubit state. -/
noncomputable def WignerDeficit.absolutePauliInvariants (σ : WignerDeficit.QubitMatrix) :
    ℝ × ℝ × ℝ :=
  (|WignerDeficit.bloch σ .X|, |WignerDeficit.bloch σ .Y|, |WignerDeficit.bloch σ .Z|)

noncomputable def WignerDeficit.blochProduct (σ : WignerDeficit.QubitMatrix) : ℝ :=
  WignerDeficit.bloch σ .X * WignerDeficit.bloch σ .Y * WignerDeficit.bloch σ .Z

/-- Dutta and Tushar, arXiv:2603.20792v4, Conjecture 5.5, Eq. (20). -/
def wishpool_target_prop : Prop :=
  ∃ f : (ℝ × ℝ × ℝ) → ℝ,
    (∀ σ : WignerDeficit.QubitMatrix, WignerDeficit.IsDensity σ →
      0 ≤ f (WignerDeficit.absolutePauliInvariants σ) ∧
        (f (WignerDeficit.absolutePauliInvariants σ) = 0 ↔ WignerDeficit.blochProduct σ ≤ 0)) ∧
    ∀ ρ σ : WignerDeficit.QubitMatrix,
      WignerDeficit.IsDensity ρ → WignerDeficit.bloch ρ .Z = 0 →
      0 < WignerDeficit.COne ρ → WignerDeficit.IsDensity σ →
      0 < WignerDeficit.blochProduct σ →
      WignerDeficit.deficit ρ σ = WignerDeficit.COne ρ * f (WignerDeficit.absolutePauliInvariants σ)
