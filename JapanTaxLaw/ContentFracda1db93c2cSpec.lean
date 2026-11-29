import JapanTaxLaw.ContentFracda1db93c2c

/-! Independent restatement: negation of the complementary comparison.
    Agreement is universal over all Nat numerator/denominator pairs. -/
namespace JapanTaxLaw.ContentFracda1db93c2c

def specMeets (n d : Nat) : Bool := !decide (num * d < den * n)

theorem agree_spec_impl (n d : Nat) : specMeets n d = meets n d := by
  unfold specMeets meets
  by_cases h : den * n <= num * d
  · have hn : ¬ num * d < den * n := Nat.not_lt.mpr h
    simp [h, hn]
  · have hle : num * d < den * n := Nat.lt_of_not_ge h
    simp [h, hle]

end JapanTaxLaw.ContentFracda1db93c2c
