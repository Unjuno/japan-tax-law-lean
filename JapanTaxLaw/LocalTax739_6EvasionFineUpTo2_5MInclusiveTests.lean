import JapanTaxLaw.LocalTax739_6EvasionFineUpTo2_5MInclusiveSpec

/- Kernel-decided boundary checks for 「個人の道府県民税の納税者又は特別徴収義務者が前条第一項又は第二項（これらの規定を同条第八項において準用する場合を含む。以下この条において同じ。）の規定による滞納処分の執行を免れる目的でその財産を隠蔽し、損壊し、若しくは道府県及び市町村の不利益に処分し、その財産に係る負担を偽つて増加する行為をし、又はその現状を改変して、その財産の価額を減損し、若しくはその滞納処分に係る滞納処分費を増大させる行為をしたときは、その者は、三年以下の拘禁刑若しくは二百五十万円以下の罰金に処し、又はこ」. -/
namespace JapanTaxLaw.LocalTax739_6EvasionFineUpTo2_5MInclusive

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = true := by decide  -- zero
example : inScopeBool 1 = true := by decide  -- small_input
example : inScopeBool 2_499_999 = true := by decide  -- threshold_below
example : inScopeBool 2_500_000 = true := by decide  -- threshold_at (inclusive)
example : inScopeBool 2_500_001 = false := by decide  -- threshold_above
example : inScope 0 := by unfold inScope; decide  -- zero (Prop)
example : inScope 2_500_000 := by unfold inScope; decide  -- threshold_at (inclusive, Prop)
example : ¬ inScope 2_500_001 := by unfold inScope; decide  -- outside (Prop)
example : inScope 2_500_000 ↔ specInScope 2_500_000 := agree_scope 2_500_000
example (fine : Nat) : inScope fine ↔ specInScope fine := agree_scope fine

end JapanTaxLaw.LocalTax739_6EvasionFineUpTo2_5MInclusive
