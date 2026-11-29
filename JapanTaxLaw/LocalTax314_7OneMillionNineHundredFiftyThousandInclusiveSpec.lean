import JapanTaxLaw.LocalTax314_7OneMillionNineHundredFiftyThousandInclusive

/-
# LocalTax314_7OneMillionNineHundredFiftyThousandInclusiveSpec — independent spec for 地方税法 Num 314_7/11

Needle 「いて「人的控除差調整額」という。）を控除した金額が零以上であるとき当該控除後の金額について、次の表の上欄に掲げる金額の区分に応じ、それぞれ同表の下欄に掲げる割合百九十五万円以下」.
The implementation uses `amount <= 1_950_000`; this independent spec states the
statutory INCLUSIVE boundary as `amount <= 1_950_000`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax314_7OneMillionNineHundredFiftyThousandInclusive

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := amount <= 1_950_000

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax314_7OneMillionNineHundredFiftyThousandInclusive
