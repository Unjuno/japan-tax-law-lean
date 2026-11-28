import JapanTaxLaw.LocalTax317_7FalseStatementFineUpTo500KInclusive

/-
# LocalTax317_7FalseStatementFineUpTo500KInclusiveSpec — independent spec for 地方税法 Num 317_7/1

Needle 「前条第一項から第四項までの規定により提出すべき給与支払報告書、届出書若しくは公的年金等支払報告書を提出しなかつたとき、又は虚偽の記載をした給与支払報告書、届出書若しくは公的年金等支払報告書を提出したときは、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。」.
The implementation uses `fine <= 500_000`; this independent spec states the
statutory INCLUSIVE boundary as `fine <= 500_000`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax317_7FalseStatementFineUpTo500KInclusive

open JapanTaxLaw.TaxFinance

def specInScope (fine : Nat) : Prop := fine <= 500_000

theorem agree_scope (fine : Nat) : inScope fine ↔ specInScope fine := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax317_7FalseStatementFineUpTo500KInclusive
