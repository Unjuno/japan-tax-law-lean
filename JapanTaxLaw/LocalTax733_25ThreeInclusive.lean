import JapanTaxLaw.TaxFinance

/-
# LocalTax733_25ThreeInclusive — pinned clause 「若しくはその滞納処分に係る滞納処分費を増大させる行為をしたときは、その者は、三年以下の拘禁」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 733_25, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|2ca2ab10a70c0d8cb4558f247b9313b61f2fa8e0fe1ed07528f62af275b2d5a6.
原文逐語: 「若しくはその滞納処分に係る滞納処分費を増大させる行為をしたときは、その者は、三年以下の拘禁」
Scope: ONLY the 三年以下 INCLUSIVE ceiling on the 拘禁刑 (imprisonment for at most three years) in 地方税法 art. 733_25(1). The 罰金, the 滞納処分執行免避行為の構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax733_25ThreeInclusive

open JapanTaxLaw.TaxFinance

/-- 「三以下」 — statutory threshold literal 3; INCLUSIVE boundary. -/
def inScope (years : Nat) : Prop := years <= 3

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (years : Nat) : Bool := decide (years <= 3)

end JapanTaxLaw.LocalTax733_25ThreeInclusive
