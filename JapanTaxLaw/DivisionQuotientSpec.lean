import JapanTaxLaw.DivisionQuotient

/-! Independent specification: the quotient is the unique natural number q
    satisfying `b*q ≤ a ∧ a < (q+1)*b` for a positive divisor b. This is the
    division algorithm (bounds), not a second implementation of `/`. -/

namespace JapanTaxLaw.DivisionQuotient

def specQuotient (amount divisor q : Nat) : Prop :=
  0 < divisor ∧ divisor * q ≤ amount ∧ amount < (q + 1) * divisor

instance (a b q : Nat) : Decidable (specQuotient a b q) := by
  unfold specQuotient
  infer_instance

theorem divide_satisfies_spec (a b : Nat) (hb : 0 < b) : specQuotient a b (divide a b) := by
  unfold divide specQuotient
  refine ⟨hb, ?_, ?_⟩
  · simpa [Nat.mul_comm] using Nat.div_mul_le_self a b
  · have hmod : a % b < b := Nat.mod_lt a hb
    calc
      a = b * (a / b) + a % b := (Nat.div_add_mod a b).symm
      _ < b * (a / b) + b := Nat.add_lt_add_left hmod (b * (a / b))
      _ = b * (a / b + 1) := by simp [Nat.mul_add]
      _ = (a / b + 1) * b := by simp [Nat.mul_comm]

theorem quotient_unique (a b q : Nat) (hq : specQuotient a b q) : q = divide a b := by
  unfold specQuotient at hq
  unfold divide
  rcases hq with ⟨_, hlo, hhi⟩
  have hlo' : q * b ≤ a := by simpa [Nat.mul_comm] using hlo
  exact (Nat.div_eq_of_lt_le hlo' hhi).symm

theorem divide_zero (b : Nat) : divide 0 b = 0 := by simp [divide]
theorem divide_one (a : Nat) : divide a 1 = a := by simp [divide]
theorem divide_self (b : Nat) (hb : 0 < b) : divide b b = 1 := by
  unfold divide
  exact Nat.div_self hb

theorem divide_multiple (b k : Nat) (hb : 0 < b) : divide (b * k) b = k := by
  unfold divide
  exact Nat.mul_div_right k hb

theorem divide_monotone (a c b : Nat) (h : a ≤ c) : divide a b ≤ divide c b := by
  unfold divide
  exact Nat.div_le_div_right h

end JapanTaxLaw.DivisionQuotient
