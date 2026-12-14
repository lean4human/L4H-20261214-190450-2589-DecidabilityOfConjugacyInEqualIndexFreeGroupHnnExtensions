import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (rank : ℕ) (H K : Subgroup (FreeGroup (Fin rank))) (rho : H ≃* K) (m : ℕ),
    1 < m → H.index = m → K.index = m →
    let Alphabet := Sum (Fin rank) Unit
    let Ambient := FreeGroup Alphabet
    let includeBase : FreeGroup (Fin rank) →* Ambient :=
      FreeGroup.lift (fun generator => FreeGroup.of (Sum.inl generator : Alphabet))
    let stableLetter : Ambient := FreeGroup.of (Sum.inr ())
    let relations : Subgroup Ambient := Subgroup.normalClosure
      (Set.range fun h : H =>
        stableLetter * includeBase (h : FreeGroup (Fin rank)) * stableLetter⁻¹ *
          (includeBase (rho h : FreeGroup (Fin rank)))⁻¹)
    let Word := List (ℕ × Bool)
    let evalWord : Word → Ambient := fun word =>
      word.foldr (fun letter tail =>
        let generator : Ambient :=
          if bound : letter.1 < rank then
            FreeGroup.of (Sum.inl (⟨letter.1, bound⟩ : Fin rank))
          else
            stableLetter
        (if letter.2 then generator else generator⁻¹) * tail) 1
    ∃ answer : Word × Word → Bool,
      Computable answer ∧
        ∀ leftWord rightWord : Word,
          answer (leftWord, rightWord) = true ↔
            ∃ conjugator : Ambient,
              conjugator * evalWord leftWord * conjugator⁻¹ * (evalWord rightWord)⁻¹ ∈ relations
