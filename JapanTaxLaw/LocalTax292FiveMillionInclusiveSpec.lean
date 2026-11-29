import JapanTaxLaw.LocalTax292FiveMillionInclusive

/-
# LocalTax292FiveMillionInclusiveSpec — independent spec for 地方税法 Num 292/1

Needle 「金額が五百万円以下であること。」.
The implementation uses `amount <= 5_000_000`; this independent spec states the
statutory INCLUSIVE boundary as `amount <= 5_000_000`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax292FiveMillionInclusive

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := amount <= 5_000_000

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax292FiveMillionInclusive
