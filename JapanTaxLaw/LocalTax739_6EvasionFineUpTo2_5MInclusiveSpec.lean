import JapanTaxLaw.LocalTax739_6EvasionFineUpTo2_5MInclusive

/-
# LocalTax739_6EvasionFineUpTo2_5MInclusiveSpec — independent spec for 地方税法 Num 739_6/1

Needle 「個人の道府県民税の納税者又は特別徴収義務者が前条第一項又は第二項（これらの規定を同条第八項において準用する場合を含む。以下この条において同じ。）の規定による滞納処分の執行を免れる目的でその財産を隠蔽し、損壊し、若しくは道府県及び市町村の不利益に処分し、その財産に係る負担を偽つて増加する行為をし、又はその現状を改変して、その財産の価額を減損し、若しくはその滞納処分に係る滞納処分費を増大させる行為をしたときは、その者は、三年以下の拘禁刑若しくは二百五十万円以下の罰金に処し、又はこ」.
The implementation uses `fine <= 2_500_000`; this independent spec states the
statutory INCLUSIVE boundary as `fine <= 2_500_000`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax739_6EvasionFineUpTo2_5MInclusive

open JapanTaxLaw.TaxFinance

def specInScope (fine : Nat) : Prop := fine <= 2_500_000

theorem agree_scope (fine : Nat) : inScope fine ↔ specInScope fine := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax739_6EvasionFineUpTo2_5MInclusive
