import JapanTaxLaw.LocalTax314_2OldAnnuityPremiumAtMost40KInclusive

/-
# LocalTax314_2OldAnnuityPremiumAtMost40KInclusiveSpec — independent spec for 地方税法 Num 314_2/1

Needle 「を超え四万円以下である場合」.
The implementation uses `amount <= 40_000`; this independent spec states the
statutory INCLUSIVE boundary as `amount <= 40_000`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax314_2OldAnnuityPremiumAtMost40KInclusive

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := amount <= 40_000

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax314_2OldAnnuityPremiumAtMost40KInclusive
