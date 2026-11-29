import JapanTaxLaw.LocalTax314_7FourInclusive

/-
# LocalTax314_7FourInclusiveSpec — independent spec for 地方税法 Num 314_7/2

Needle 「都道府県等が指定対象期間の初日前四年以内（当該都道府県等が指定を受けていた期間に限る。次号において「特定期間」という。）において前各号に掲げる基準のうち適合すべきこととされていたものに適合していなかつ」.
The implementation uses `amount <= 4`; this independent spec states the
statutory INCLUSIVE boundary as `amount <= 4`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax314_7FourInclusive

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := amount <= 4

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax314_7FourInclusive
