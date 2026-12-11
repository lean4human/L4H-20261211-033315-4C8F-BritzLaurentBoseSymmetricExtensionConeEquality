-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Quantum.Entanglement.SymmetricExtensions.DickeExtension

open D5.S3.Quantum.Entanglement.SymmetricExtensions.DickeExtension

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro n t hn ht
  let root : Fin (t + 1) := ⟨0, Nat.zero_lt_succ t⟩
  change ∀ ρ : Matrix (Fin n × Fin n) (Fin n × Fin n) ℂ,
    ρ.IsHermitian → pairSymmetricProjector * ρ * pairSymmetricProjector = ρ →
      ((∃ E : Matrix (Fin (t + 1) → Fin n) (Fin (t + 1) → Fin n) ℂ,
        StarExtension root ρ E) ↔
      (∃ E : Matrix (Fin (t + 1) → Fin n) (Fin (t + 1) → Fin n) ℂ,
        CompleteExtension ρ E))
  intro ρ hHermitian hρ
  constructor
  · rintro ⟨E, hE⟩
    exact ⟨E, (same_matrix root ρ hρ E).mp hE⟩
  · rintro ⟨E, hE⟩
    exact ⟨E, (same_matrix root ρ hρ E).mpr hE⟩
