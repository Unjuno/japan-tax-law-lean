import JapanTaxLaw.TaxFinance

/-
# LocalTax144_12FiveHundredThousandInclusive — pinned clause 「年以下の拘禁刑又は五十万円以下」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 144_12, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|2b60daf60452b150072b22f26c567572dbded5e11b42d717989e09db78d0ef6e.
原文逐語: 「年以下の拘禁刑又は五十万円以下」
Scope: ONLY the 五十万以下 INCLUSIVE threshold on the statutory subject in 地方税法 art. 144_12(1). The other literals, the 構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax144_12FiveHundredThousandInclusive

open JapanTaxLaw.TaxFinance

/-- 「五十万以下」 — statutory threshold literal 500_000; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 500_000

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 500_000)

end JapanTaxLaw.LocalTax144_12FiveHundredThousandInclusive
