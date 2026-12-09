import Mathlib.Combinatorics.Enumerative.Partition.Basic
import Mathlib.SetTheory.Cardinal.Finite

/-- Convention (A) with no part equal to 1 and distinct lower parts.
Lower parity is 0 for the lower-even family and 1 for the lower-odd family. -/
def AlanaziOddConventionA.family {n : ℕ} (parity : ℕ) (partition : Nat.Partition n) :
    Prop :=
  (1 ∉ partition.parts) ∧
    (partition.parts.filter (fun a => a % 2 = parity)).Nodup ∧
    (∃ a ∈ partition.parts, a % 2 = parity) ∧
    ∀ a ∈ partition.parts, ∀ b ∈ partition.parts,
      a % 2 = parity → b % 2 = 1 - parity → a < b

/-- Alanazi et al., Conjecture 10.1, the odd Convention (A) clause. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, Odd n → 15 < n →
    Nat.card {p : Nat.Partition n // AlanaziOddConventionA.family 1 p} <
      Nat.card {p : Nat.Partition n // AlanaziOddConventionA.family 0 p}
