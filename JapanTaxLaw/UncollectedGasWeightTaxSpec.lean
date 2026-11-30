import JapanTaxLaw.UncollectedGasWeightTax

/-!
# UncollectedGasWeightTaxSpec — independent restatement

Pinned: law 341CO0000000005 / art.12(3)(ii); needle 「…割合を…重量に乗じて
得た重量につき、…税率により計算した金額」.

Independent formulation: a two-stage floored rational computation. The
agreement bridge is proved separately; spec definitions do not reference
implementation identifiers.
-/

namespace JapanTaxLaw.UncollectedGasWeightTax

/-- 独立定式: 割合適用後の重量 = floor(weight * num / den)、den=0 は 0。 -/
def specWeight (weight : Nat) (num : Nat) (den : Nat) : Nat :=
  match den with
  | 0 => 0
  | _ => (weight * num) / den

/-- 独立定式: 税額 = floor(specWeight * rateNum / rateDen)。 -/
def specTax (weight : Nat) (num : Nat) (den : Nat)
    (rateNum : Nat) (rateDen : Nat) : Nat :=
  match rateDen with
  | 0 => 0
  | _ => (specWeight weight num den * rateNum) / rateDen

theorem agreeWeight (weight num den : Nat) :
    proratedWeight weight num den = specWeight weight num den := by
  unfold proratedWeight specWeight
  by_cases h : den = 0 <;> simp [h]

theorem agreeTax (weight num den rateNum rateDen : Nat) :
    taxAmount weight num den rateNum rateDen =
      specTax weight num den rateNum rateDen := by
  unfold taxAmount specTax
  rw [agreeWeight]
  by_cases h : rateDen = 0 <;> simp [h]

example : specTax 100 1 2 5 100 = 2 := by decide
example : specTax 100 1 2 1 2 = 25 := by decide

end JapanTaxLaw.UncollectedGasWeightTax
