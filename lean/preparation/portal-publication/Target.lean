import Mathlib

def wishpool_target_prop : Prop := (
let consecutiveProduct (x k : ℕ) : ℕ :=
  Finset.prod (Finset.Icc 1 k) (fun i => x + i)
let singleExponentFactor (x k : ℕ) : ℕ :=
  let n := consecutiveProduct x k
  Finset.prod (n.primeFactors.filter (fun p => n.factorization p = 1)) id
let repeatedPrimePowerFactor (x k : ℕ) : ℕ :=
  let n := consecutiveProduct x k
  Finset.prod (n.primeFactors.filter (fun p => 2 ≤ n.factorization p))
    (fun p => p ^ n.factorization p)
∀ x : ℕ, 1 ≤ x →
  let bound : ℕ := max x (512 - x) - 1
  let threshold : ℕ :=
    ((Finset.Icc 1 bound).filter
      (fun k => repeatedPrimePowerFactor x k ≤ singleExponentFactor x k)).sup id
  threshold ≤ bound ∧
    (∀ k : ℕ, threshold < k → singleExponentFactor x k < repeatedPrimePowerFactor x k) ∧
    (∀ t : ℕ, (∀ k : ℕ, t < k → singleExponentFactor x k < repeatedPrimePowerFactor x k) →
      threshold ≤ t)
)
