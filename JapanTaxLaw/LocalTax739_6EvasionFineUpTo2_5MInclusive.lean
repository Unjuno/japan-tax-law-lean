import JapanTaxLaw.TaxFinance

/-
# LocalTax739_6EvasionFineUpTo2_5MInclusive — pinned clause 「個人の道府県民税の納税者又は特別徴収義務者が前条第一項又は第二項（これらの規定を同条第八項において準用する場合を含む。以下この条において同じ。）の規定による滞納処分の執行を免れる目的でその財産を隠蔽し、損壊し、若しくは道府県及び市町村の不利益に処分し、その財産に係る負担を偽つて増加する行為をし、又はその現状を改変して、その財産の価額を減損し、若しくはその滞納処分に係る滞納処分費を増大させる行為をしたときは、その者は、三年以下の拘禁刑若しくは二百五十万円以下の罰金に処し、又はこ」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 739_6, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|12084a885d2bfcc0a602ff611e27283b0acb2ef8d7989713e2222dfc676198a2.
原文逐語: 「個人の道府県民税の納税者又は特別徴収義務者が前条第一項又は第二項（これらの規定を同条第八項において準用する場合を含む。以下この条において同じ。）の規定による滞納処分の執行を免れる目的でその財産を隠蔽し、損壊し、若しくは道府県及び市町村の不利益に処分し、その財産に係る負担を偽つて増加する行為をし、又はその現状を改変して、その財産の価額を減損し、若しくはその滞納処分に係る滞納処分費を増大させる行為をしたときは、その者は、三年以下の拘禁刑若しくは二百五十万円以下の罰金に処し、又はこ」
Scope: ONLY the 二百五十万円以下 (fine <= 2500000) INCLUSIVE fine ceiling for concealing property to evade a 道府県民税 levy under 地方税法 art. 739_6(1). The 三年以下の拘禁刑 imprisonment limb, the 併科 clause, the conduct elements and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax739_6EvasionFineUpTo2_5MInclusive

open JapanTaxLaw.TaxFinance

/-- 「二百五十万円以下」 — statutory threshold literal 2_500_000; INCLUSIVE boundary. -/
def inScope (fine : Nat) : Prop := fine <= 2_500_000

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (fine : Nat) : Bool := decide (fine <= 2_500_000)

end JapanTaxLaw.LocalTax739_6EvasionFineUpTo2_5MInclusive
