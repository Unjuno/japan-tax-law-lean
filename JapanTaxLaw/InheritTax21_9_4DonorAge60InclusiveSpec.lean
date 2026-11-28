import JapanTaxLaw.InheritTax21_9_4DonorAge60Inclusive

/-
# InheritTax21_9_4DonorAge60InclusiveSpec — independent spec for 相続税法 Num 21_9/4

Needle 「六十歳以上の者からの贈与により財産を取得した場合にその年の中途においてその者の養子となつたこと」.
The implementation uses `60 <= age`; this independent spec states the
statutory INCLUSIVE boundary as `60 <= age`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.InheritTax21_9_4DonorAge60Inclusive

open JapanTaxLaw.TaxFinance

def specInScope (age : Nat) : Prop := 60 <= age

theorem agree_scope (age : Nat) : inScope age ↔ specInScope age := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.InheritTax21_9_4DonorAge60Inclusive
