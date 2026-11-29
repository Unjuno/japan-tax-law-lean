import JapanTaxLaw.TaxFinance

/-
# LocalTax169TwoInclusive — pinned clause 「行為をした者は、二年以下」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 169, paragraph 3.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|7d39b388e329bb72aed1421ca6fbbce8d56b603e5f2616f888b15acba603d0a5.
原文逐語: 「行為をした者は、二年以下」
Scope: ONLY the 二年以下 INCLUSIVE ceiling on the 拘禁刑 (imprisonment of at most 2 years) in 地方税法 art. 169(3). The other literal 百五十万円以下, the 構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax169TwoInclusive

open JapanTaxLaw.TaxFinance

/-- 「二年以下」 — statutory threshold literal 2; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 2

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 2)

end JapanTaxLaw.LocalTax169TwoInclusive
