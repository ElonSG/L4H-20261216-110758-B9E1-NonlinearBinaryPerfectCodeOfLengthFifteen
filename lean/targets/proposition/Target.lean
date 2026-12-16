import Mathlib.InformationTheory.Hamming

abbrev Word37196 (q n : ℕ) := Fin n → Fin q
abbrev Code37196 (q n : ℕ) := Finset (Word37196 q n)

def perfect37196 {q n : ℕ} (t : ℕ) (C : Code37196 q n) : Prop :=
  ∀ y, ∃! c, c ∈ C ∧ hammingDist y c ≤ t

def nontrivial37196 {q n : ℕ} (C : Code37196 q n) : Prop :=
  2 < C.card ∧ C.card < q ^ n

def same37196 {q n : ℕ} (A B : Code37196 q n) : Prop :=
  ∃ f : Word37196 q n ≃ Word37196 q n,
    (∀ x y, hammingDist (f x) (f y) = hammingDist x y) ∧
    ∀ x, x ∈ A ↔ f x ∈ B

def wishpool_target_prop : Prop :=
  ∃ C : Code37196 2 15, perfect37196 1 C ∧
    ∀ D : Code37196 2 15, (0 : Word37196 2 15) ∈ D →
      (∀ x ∈ D, ∀ y ∈ D, x + y ∈ D) → ¬ same37196 C D