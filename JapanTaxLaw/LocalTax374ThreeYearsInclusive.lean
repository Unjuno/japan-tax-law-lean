import JapanTaxLaw.TaxFinance

/-
# LocalTax374ThreeYearsInclusive — pinned clause 「若しくは市町村の不利益に処分し、その財産に係る負担を偽つて増加する行為をし、又はその現状を改変して、その財産の価額を減損し、若しくはその滞納処分に係る滞納処分費を増大させる行為をしたときは、その者は、三年以下の拘禁刑若し」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 374, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|9c847d661bf82f63cfc13c2be3179c49567e0cae71d60fb7765ab9211561c6e5.
原文逐語: 「若しくは市町村の不利益に処分し、その財産に係る負担を偽つて増加する行為をし、又はその現状を改変して、その財産の価額を減損し、若しくはその滞納処分に係る滞納処分費を増大させる行為をしたときは、その者は、三年以下の拘禁刑若し」
Scope: ONLY the 三年以下 (an imprisonment term of at most three years for concealing property to evade 固定資産税 collection) INCLUSIVE ceiling in 地方税法 art. 374(1). The 財産隠蔽手段, the 罰金 amount and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax374ThreeYearsInclusive

open JapanTaxLaw.TaxFinance

/-- 「三以下」 — statutory threshold literal 3; INCLUSIVE boundary. -/
def inScope (years : Nat) : Prop := years <= 3

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (years : Nat) : Bool := decide (years <= 3)

end JapanTaxLaw.LocalTax374ThreeYearsInclusive
