import Mathlib

open scoped BigOperators

noncomputable def fernandoKousikQuarticSum (K : Type) [Field K] (j : ℕ) : Polynomial K :=
  ∑ i ∈ Finset.range j, (Polynomial.X : Polynomial K) ^ (4 ^ i)

noncomputable def fernandoKousikQuestion37 (K : Type) [Field K] (e : ℕ) : Polynomial K :=
  fernandoKousikQuarticSum K e * fernandoKousikQuarticSum K 3 ^ (4 ^ (e - 2)) +
    (fernandoKousikQuarticSum K 2 * fernandoKousikQuarticSum K 3) ^ (4 ^ (e - 2))

def wishpool_target_prop : Prop :=
  ∀ (K : Type) [Field K] [Fintype K] (e : ℕ),
    2 < e → Fintype.card K = 4 ^ e →
      (Function.Bijective (fernandoKousikQuestion37 K e).eval ↔ e = 5)
