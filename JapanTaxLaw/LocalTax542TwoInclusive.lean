import JapanTaxLaw.TaxFinance

/-
# LocalTax542TwoInclusive — pinned clause 「違反行為をした者は、二年以下の拘禁」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 542, paragraph 3.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|cdc082a72fd8d5d35d5656534619781fe3a1c3e9277e572267bdd0a2147b2433.
原文逐語: 「違反行為をした者は、二年以下の拘禁」
Scope: ONLY the 二年以下 INCLUSIVE ceiling on the 拘禁刑 (imprisonment for at most two years) in 地方税法 art. 542(3). The 百五十万円以下 fine, the 違反行為の構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax542TwoInclusive

open JapanTaxLaw.TaxFinance

/-- 「二以下」 — statutory threshold literal 2; INCLUSIVE boundary. -/
def inScope (years : Nat) : Prop := years <= 2

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (years : Nat) : Bool := decide (years <= 2)

end JapanTaxLaw.LocalTax542TwoInclusive
