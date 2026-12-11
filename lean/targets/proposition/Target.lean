import Mathlib

-- m(n) = ∑_{e ∣ n} (-1)^{e+1} μ(e)   (note.tex, Section 1)
def mFun (n : ℕ) : ℤ :=
  ∑ e ∈ n.divisors, (-1 : ℤ) ^ (e + 1) * (ArithmeticFunction.moebius e : ℤ)

-- Corollary (Arbitrary divisor weights). The weight w is a complex-valued function on
-- the positive integers; its value at 0 is never used (0 is neither a divisor nor 2^j).
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n → ∀ r : ℕ, 1 ≤ r → ∀ w : ℕ → ℂ,
    ∑ d ∈ n.divisors, ((mFun d : ℂ)) ^ r * w d =
      w 1 + (2 : ℂ) ^ r * ∑ j ∈ Finset.Icc 1 (padicValNat 2 n), w (2 ^ j)
