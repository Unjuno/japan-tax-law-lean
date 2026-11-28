import JapanTaxLaw.LocalTax154LoadAtMost2TonsInclusive

/-
# LocalTax154LoadAtMost2TonsInclusiveSpec — independent spec for 地方税法 Num 154/1

Needle 「（２）　最大積載量が一トンを超え、二トン以下のもの」.
The implementation uses `load <= 2`; this independent spec states the
statutory INCLUSIVE boundary as `load <= 2`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax154LoadAtMost2TonsInclusive

open JapanTaxLaw.TaxFinance

def specInScope (load : Nat) : Prop := load <= 2

theorem agree_scope (load : Nat) : inScope load ↔ specInScope load := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax154LoadAtMost2TonsInclusive
