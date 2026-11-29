import JapanTaxLaw.LocalTax448ThreeInclusive

/-
# LocalTax448ThreeInclusiveSpec — independent spec for 地方税法 Num 448/1

Needle 「円ホ三輪以上のもの（総務省令で定」.
The implementation uses `3 <= amount`; this independent spec states the
statutory INCLUSIVE boundary as `3 <= amount`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax448ThreeInclusive

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := 3 <= amount

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax448ThreeInclusive
