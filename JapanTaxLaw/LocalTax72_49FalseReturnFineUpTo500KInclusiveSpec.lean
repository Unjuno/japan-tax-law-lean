import JapanTaxLaw.LocalTax72_49FalseReturnFineUpTo500KInclusive

/-
# LocalTax72_49FalseReturnFineUpTo500KInclusiveSpec — independent spec for 地方税法 Num 72_49/1

Needle 「前条第五項に規定する更正請求書に偽りの記載をして関係道府県知事に提出したときは、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。」.
The implementation uses `fine <= 500_000`; this independent spec states the
statutory INCLUSIVE boundary as `fine <= 500_000`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax72_49FalseReturnFineUpTo500KInclusive

open JapanTaxLaw.TaxFinance

def specInScope (fine : Nat) : Prop := fine <= 500_000

theorem agree_scope (fine : Nat) : inScope fine ↔ specInScope fine := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax72_49FalseReturnFineUpTo500KInclusive
