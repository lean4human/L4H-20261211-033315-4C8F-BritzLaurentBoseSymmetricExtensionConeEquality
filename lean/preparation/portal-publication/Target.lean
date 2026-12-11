import Mathlib

open scoped BigOperators ComplexOrder Pointwise

def wishpool_target_prop : Prop :=
  ∀ (n t : ℕ), 1 ≤ n → 2 ≤ t →
    let Register := Fin (t + 1)
    let Pair := Fin n × Fin n
    let Word := Register → Fin n
    let root : Register := ⟨0, Nat.zero_lt_succ t⟩
    let pairProjector : Matrix Pair Pair ℂ :=
      1 - (2 : ℂ)⁻¹ • (1 - Equiv.Perm.permMatrix ℂ (Equiv.prodComm (Fin n) (Fin n)))
    let permutationMatrix (σ : Equiv.Perm Register) : Matrix Word Word ℂ :=
      Equiv.Perm.permMatrix ℂ (Equiv.arrowCongr σ.symm (Equiv.refl (Fin n)))
    let leafProjector : Matrix Word Word ℂ := by
      classical
      exact Finset.expect Finset.univ
        (fun g : MulAction.stabilizer (Equiv.Perm Register) ({root} : Finset Register) =>
          permutationMatrix g.val)
    let fullProjector : Matrix Word Word ℂ :=
      Finset.expect Finset.univ permutationMatrix
    let marginal (a b : Register) (E : Matrix Word Word ℂ) : Matrix Pair Pair ℂ :=
      let fill (u : Pair) (rest : {k : Register // k ≠ a ∧ k ≠ b} → Fin n)
          (k : Register) : Fin n :=
        if ha : k = a then u.1 else
        if hb : k = b then u.2 else rest ⟨k, ha, hb⟩
      fun u v => ∑ rest : ({k : Register // k ≠ a ∧ k ≠ b} → Fin n),
        E (fill u rest) (fill v rest)
    let fullyPPT (E : Matrix Word Word ℂ) : Prop :=
      ∀ S : Finset Register, S.Nonempty → S ≠ Finset.univ →
        (show Matrix Word Word ℂ from
          fun x y => E (S.piecewise y x) (S.piecewise x y)).PosSemidef
    ∀ ρ : Matrix Pair Pair ℂ, ρ.IsHermitian → pairProjector * ρ * pairProjector = ρ →
      ((∃ E : Matrix Word Word ℂ,
        E.PosSemidef ∧ leafProjector * E * leafProjector = E ∧
          (∀ i : Register, root ≠ i → marginal root i E = ρ) ∧ fullyPPT E) ↔
      (∃ E : Matrix Word Word ℂ,
        E.PosSemidef ∧ fullProjector * E * fullProjector = E ∧
          (∀ a b : Register, a ≠ b → marginal a b E = ρ) ∧ fullyPPT E))
