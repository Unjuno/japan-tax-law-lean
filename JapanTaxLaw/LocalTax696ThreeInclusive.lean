import JapanTaxLaw.TaxFinance

/-
# LocalTax696ThreeInclusive — pinned clause 「に係る滞納処分費を増大させる行為をしたときは、その者は、三年以下の拘禁刑若し」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 696, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|c49f02f95a94ba9c93efc157cddb26322852b33e394a97c70d01a6f491a9f686.
原文逐語: 「に係る滞納処分費を増大させる行為をしたときは、その者は、三年以下の拘禁刑若し」
Scope: ONLY the 三年以下 INCLUSIVE ceiling on the 拘禁刑 (imprisonment for at most three years) in 地方税法 art. 696(1). The 財産減損・滞納処分費増大行為の構成要件, the 罰金 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax696ThreeInclusive

open JapanTaxLaw.TaxFinance

/-- 「三以下」 — statutory threshold literal 3; INCLUSIVE boundary. -/
def inScope (years : Nat) : Prop := years <= 3

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (years : Nat) : Bool := decide (years <= 3)

end JapanTaxLaw.LocalTax696ThreeInclusive
