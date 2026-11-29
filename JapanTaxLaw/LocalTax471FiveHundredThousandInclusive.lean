import JapanTaxLaw.TaxFinance

/-
# LocalTax471FiveHundredThousandInclusive — pinned clause 「の違反行為をした者は、一年以下の拘禁刑又は五十万円以下」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 471, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|43d78cb3883b7507b69c0229556303616970c84697096492212a78747b45f8e8.
原文逐語: 「の違反行為をした者は、一年以下の拘禁刑又は五十万円以下」
Scope: ONLY the 五十万以下 INCLUSIVE ceiling on the 罰金 (fine of at most 500_000 yen) in 地方税法 art. 471(1). The other literals (incl. 一年以下), the 構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax471FiveHundredThousandInclusive

open JapanTaxLaw.TaxFinance

/-- 「五十万以下」 — statutory threshold literal 500_000; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 500_000

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 500_000)

end JapanTaxLaw.LocalTax471FiveHundredThousandInclusive
