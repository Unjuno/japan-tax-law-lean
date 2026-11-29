import JapanTaxLaw.TaxFinance

/-
# LocalTax485_4ThreeInclusive — pinned clause 「行為をしたときは、その者は、三年以下の拘禁」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 485_4, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|8e3b73ee73d4745711ec731f825a1a3c3008debcebd3801edd417378cbdfa00a.
原文逐語: 「行為をしたときは、その者は、三年以下の拘禁」
Scope: ONLY the 三年以下 INCLUSIVE ceiling on the 拘禁刑 (imprisonment of at most three years) in 地方税法 art. 485_4(1). The 滞納処分費増大行為の構成要件, the 罰金 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax485_4ThreeInclusive

open JapanTaxLaw.TaxFinance

/-- 「三以下」 — statutory threshold literal 3; INCLUSIVE boundary. -/
def inScope (years : Nat) : Prop := years <= 3

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (years : Nat) : Bool := decide (years <= 3)

end JapanTaxLaw.LocalTax485_4ThreeInclusive
