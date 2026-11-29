import JapanTaxLaw.TaxFinance

/-
# LocalTax72_8FiveHundredThousandInclusive — pinned clause 「又は五十万円以下の罰」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 72_8, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|e33e7479693bef39136bdc7922b1004c7d312497f6b1642b6645262813f26d8d.
原文逐語: 「又は五十万円以下の罰」
Scope: ONLY the 五十万円以下 INCLUSIVE ceiling on the statutory amount (at most 500,000) in 地方税法 art. 72_8(1). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax72_8FiveHundredThousandInclusive

open JapanTaxLaw.TaxFinance

/-- 「五十万円以下」 — statutory threshold literal 500_000; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 500_000

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 500_000)

end JapanTaxLaw.LocalTax72_8FiveHundredThousandInclusive
