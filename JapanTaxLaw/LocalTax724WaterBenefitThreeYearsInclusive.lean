import JapanTaxLaw.TaxFinance

/-
# LocalTax724WaterBenefitThreeYearsInclusive — pinned clause 「水利地益税等の全部又は一部を免れたときは、その違反行為をした者は、三年以下の拘禁刑若し」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 724, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|00612064b8fe4bfd2c0215113598132faceb6146ea9851ab7588653444530554.
原文逐語: 「水利地益税等の全部又は一部を免れたときは、その違反行為をした者は、三年以下の拘禁刑若し」
Scope: ONLY the 三年以下 (imprisonment for at most three years) INCLUSIVE ceiling in 地方税法 art. 724(1) for the 水利地益税等 evasion offence. The 百万円以下 fine, the 併科 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax724WaterBenefitThreeYearsInclusive

open JapanTaxLaw.TaxFinance

/-- 「三年以下」 — statutory threshold literal 3; INCLUSIVE boundary. -/
def inScope (years : Nat) : Prop := years <= 3

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (years : Nat) : Bool := decide (years <= 3)

end JapanTaxLaw.LocalTax724WaterBenefitThreeYearsInclusive
