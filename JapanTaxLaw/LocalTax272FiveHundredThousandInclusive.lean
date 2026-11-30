import JapanTaxLaw.TaxFinance

/-
# LocalTax272FiveHundredThousandInclusive — pinned clause 「は五十万円以下」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 272 (ArticleTitle 「第二百七十二条」), paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|647ed7b5c09f5eabd21ca1612f770c40207ba46b3dc6d84d5f9ed81dd88e169d.
原文逐語: 「は五十万円以下」
Scope: ONLY the 五十万以下 INCLUSIVE ceiling on the standalone statutory literal 500,000 in 地方税法 art. 272(1), needle 「は五十万円以下」. All other literals, the 構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax272FiveHundredThousandInclusive

open JapanTaxLaw.TaxFinance

/-- 「五十万以下」 — statutory threshold literal 500_000; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 500_000

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 500_000)

end JapanTaxLaw.LocalTax272FiveHundredThousandInclusive
