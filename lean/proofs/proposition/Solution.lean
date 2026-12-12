-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.Quantum.Magic.QubitWignerDeficitFactorRefutation

open scoped Kronecker ComplexOrder
open D5.S3.Quantum.Information.StabilizerPairLocalUnitaryInequivalence (Pauli pauliMatrix)
open D5.S3.Quantum.Information.BinaryStabilizerLocalInequivalence (pauliSet)
open D5.S3.Quantum.Magic.WignerDistanceMinimum (COne CTwo pauliTwo)

private def upstreamPauli : WignerDeficit.Pauli → Pauli
  | .I => .I
  | .X => .X
  | .Y => .Y
  | .Z => .Z

private def targetPauli : Pauli → WignerDeficit.Pauli
  | .I => .I
  | .X => .X
  | .Y => .Y
  | .Z => .Z

private theorem upstreamPauliMatrix (p : WignerDeficit.Pauli) :
    pauliMatrix (upstreamPauli p) = WignerDeficit.pauliMatrix p := by
  cases p <;> rfl

private theorem targetPauliMatrix (p : Pauli) :
    WignerDeficit.pauliMatrix (targetPauli p) = pauliMatrix p := by
  cases p <;> rfl

private theorem pauliOne_eq : WignerDeficit.pauliOne = pauliSet := by
  apply Set.ext
  intro P
  simp only [WignerDeficit.pauliOne, pauliSet, Set.mem_setOf_eq]
  constructor
  · rintro ⟨c, hc, p, rfl⟩
    exact ⟨c, hc, upstreamPauli p, by simp only [upstreamPauliMatrix]⟩
  · rintro ⟨c, hc, p, rfl⟩
    exact ⟨c, hc, targetPauli p, by simp only [targetPauliMatrix]⟩

private theorem pauliTwo_eq : WignerDeficit.pauliTwo = pauliTwo := by
  apply Set.ext
  intro P
  simp only [WignerDeficit.pauliTwo, pauliTwo, Set.mem_setOf_eq]
  constructor
  · rintro ⟨c, hc, p, q, rfl⟩
    exact ⟨c, hc, upstreamPauli p, upstreamPauli q, by simp only [upstreamPauliMatrix]⟩
  · rintro ⟨c, hc, p, q, rfl⟩
    exact ⟨c, hc, targetPauli p, targetPauli q, by simp only [targetPauliMatrix]⟩

private theorem cOne_eq (ρ : WignerDeficit.QubitMatrix) :
    WignerDeficit.COne ρ = COne ρ := by
  rw [WignerDeficit.COne, COne, pauliOne_eq] <;> rfl

private theorem cTwo_eq (τ : WignerDeficit.TwoQubitMatrix) :
    WignerDeficit.CTwo τ = CTwo τ := by
  rw [WignerDeficit.CTwo, CTwo, pauliTwo_eq] <;> rfl

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  apply D5.S3.Quantum.Magic.QubitWignerDeficitFactorRefutation.result
  unfold wishpool_target_prop at h
  unfold D5.S3.Quantum.Magic.QubitWignerDeficitFactorRefutation.claim
  obtain ⟨f, _, hFactor⟩ := h
  refine ⟨fun σ => f (WignerDeficit.absolutePauliInvariants σ), ?_⟩
  intro ρ σ hρ hz hmagic hσ hpositive
  have hρTarget : WignerDeficit.IsDensity ρ := ⟨hρ.1, hρ.2⟩
  have hσTarget : WignerDeficit.IsDensity σ := ⟨hσ.1, hσ.2⟩
  have hmagicTarget : 0 < WignerDeficit.COne ρ := by
    simpa only [cOne_eq] using hmagic
  have hpositiveTarget : 0 < WignerDeficit.blochProduct σ := hpositive
  have hEq := hFactor ρ σ hρTarget hz hmagicTarget hσTarget hpositiveTarget
  simpa only [WignerDeficit.deficit,
    D5.S3.Quantum.Magic.QubitWignerDeficitFactorRefutation.deficit, cOne_eq, cTwo_eq] using hEq
