import JapanTaxLaw.TaxFinance

/-
# LocalTax701_66ThreeInclusive — pinned clause 「三年以下の拘禁刑若し」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 701_66, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|716867d04484167083e51791dae1d7f1a8d4f9b6e8b05214eb05e4a2a46b3d79.
原文逐語: 「三年以下の拘禁刑若し」
Scope: ONLY the 三年以下 INCLUSIVE ceiling on the 拘禁刑 (imprisonment for at most three years) in 地方税法 art. 701_66(1). The 罰金 ceiling, the 滞納処分執行免避行為の構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax701_66ThreeInclusive

open JapanTaxLaw.TaxFinance

/-- 「三以下」 — statutory threshold literal 3; INCLUSIVE boundary. -/
def inScope (years : Nat) : Prop := years <= 3

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (years : Nat) : Bool := decide (years <= 3)

end JapanTaxLaw.LocalTax701_66ThreeInclusive
