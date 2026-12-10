import Mathlib

/-- Label the four cyclic offsets by their order in this vector. -/
def MertensRangeTwo.offset (n : ℕ) : Fin 4 → Fin (n + 5) :=
  ![⟨1, by omega⟩, ⟨2, by omega⟩, ⟨n + 4, by omega⟩, ⟨n + 3, by omega⟩]

/-- Two vertices are adjacent when their cyclic displacement is a listed offset. -/
def MertensRangeTwo.adjacent (n : ℕ) (i j : Fin (n + 5)) : Prop :=
  ∃ s, j = i + MertensRangeTwo.offset n s

/-- Each vertex assigns the four distinct ranks to its four neighbors. -/
abbrev MertensRangeTwo.Profile (n : ℕ) := Fin (n + 5) → Equiv.Perm (Fin 4)

/-- Fixed points of the partner permutation represent unmatched vertices. -/
abbrev MertensRangeTwo.Matching (n : ℕ) :=
  {m : Equiv.Perm (Fin (n + 5)) // Function.Involutive m}

/-- Lower ranks are preferred. Unmatched vertices compare against rank four. -/
noncomputable def MertensRangeTwo.rank {n : ℕ} (p : MertensRangeTwo.Profile n)
    (i j : Fin (n + 5)) : ℕ :=
  if h : ∃ s, j = i + MertensRangeTwo.offset n s then (p i (Classical.choose h)).val else 4

/-- A profile succeeds if some allowed matching has no blocking pair. -/
def MertensRangeTwo.hasStableMatching {n : ℕ} (p : MertensRangeTwo.Profile n) : Prop :=
  ∃ m : MertensRangeTwo.Matching n,
    (∀ i, m.val i = i ∨ MertensRangeTwo.adjacent n i (m.val i)) ∧
    ∀ i j, ¬ (MertensRangeTwo.adjacent n i j ∧ m.val i ≠ j ∧
      MertensRangeTwo.rank p i j < MertensRangeTwo.rank p i (m.val i) ∧
      MertensRangeTwo.rank p j i < MertensRangeTwo.rank p j (m.val j))

/-- Under the uniform law on profiles, count each successful profile once. -/
noncomputable def MertensRangeTwo.solutionProbability (n : ℕ) : ℝ := by
  classical
  exact (Fintype.card {p : MertensRangeTwo.Profile n // MertensRangeTwo.hasStableMatching p} : ℝ) /
    Fintype.card (MertensRangeTwo.Profile n)

/-- Mertens, arXiv:cond-mat/0509221v2, Conjecture 3 for a cycle with range two. -/
def wishpool_target_prop : Prop :=
  ∃ q c C : ℝ, 0 < q ∧ q < 1 ∧ 0 < c ∧ 0 < C ∧
    ∀ n : ℕ, 2 ≤ n →
      c * q ^ (n + 5) ≤ MertensRangeTwo.solutionProbability n ∧
      MertensRangeTwo.solutionProbability n ≤ C * q ^ (n + 5)
