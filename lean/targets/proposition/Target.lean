import Mathlib

/-- Concatenate the decimal representations of the parts in their listed order. -/
def a110454DecimalConcatenation (parts : List ℕ) : ℕ :=
  Nat.ofDigits 10 (parts.reverse.flatMap (Nat.digits 10))

/-- The decimal values from all orderings of all distinct partitions of n. -/
def a110454Concatenations (n : ℕ) : Finset ℕ :=
  ((((Finset.range (n + 1)).erase 0).powerset.filter fun parts => parts.sum id = n).biUnion
    fun parts => parts.sort.permutations.toFinset.image a110454DecimalConcatenation)

def wishpool_target_prop : Prop :=
  (∀ n : ℕ, 1 ≤ n → n ∉ ({1, 2, 4} : Finset ℕ) →
    ∃ m ∈ a110454Concatenations n, 4 < m ∧ ¬ Nat.Prime m) ∧
  ∀ n ∈ ({1, 2, 4} : Finset ℕ),
    (a110454Concatenations n).filter (fun m => 4 < m ∧ ¬ Nat.Prime m) = ∅
