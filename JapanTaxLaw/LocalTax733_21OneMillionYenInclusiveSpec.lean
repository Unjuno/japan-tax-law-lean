import JapanTaxLaw.LocalTax733_21OneMillionYenInclusive

/-
# LocalTax733_21OneMillionYenInclusiveSpec — independent spec for 地方税法 Num 733_21/1

Needle 「拘禁刑若しくは百万円以下」.
The implementation uses `amount <= 1_000_000`; this independent spec states the
statutory INCLUSIVE boundary as `amount <= 1_000_000`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax733_21OneMillionYenInclusive

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := amount <= 1_000_000

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax733_21OneMillionYenInclusive
