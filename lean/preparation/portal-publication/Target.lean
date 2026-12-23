import Mathlib.Data.Nat.Digits.Defs
import Mathlib.Data.Finset.Card

def larisReverse (n : ℕ) : ℕ :=
  Nat.ofDigits 10 (Nat.digits 10 n).reverse

def larisProduct (n : ℕ) : ℕ := n * larisReverse n

def larisCount (n : ℕ) : ℕ :=
  (Nat.digits 10 (larisProduct n)).toFinset.card

def wishpool_target_prop : Prop :=
  (∀ n m : ℕ, 1 ≤ n → 1 ≤ m →
    larisCount (10 ^ m * n) =
      if 0 ∈ Nat.digits 10 (larisProduct n) then larisCount n else larisCount n + 1) ∧
  (∀ n : ℕ, 1 ≤ n → ¬ 10 ∣ n → larisCount n = larisCount (larisReverse n)) ∧
  (∀ m : ℕ, 1 ≤ m → larisCount (10 ^ m) = 2) ∧
  (∀ n ∈ [13,17,119,147,1069,1089,10396,14979], ∀ m : ℕ,
    1 ≤ m → larisCount (10 ^ m * n) = larisCount n) ∧
  (∀ k : ℕ, 2 ≤ k → k ≤ 10 → ∀ B : ℕ, ∃ n : ℕ, B < n ∧ larisCount n = k)
