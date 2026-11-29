import JapanTaxLaw.TaxFinance

/-
# LocalTax356ThreeHundredThousandInclusive — pinned clause 「は、三十万円以下の罰」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 356, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|30bc023b6f12c4b05a3a29014f3700f4e32e97627725369a1ca8b953bfb43b8f.
原文逐語: 「は、三十万円以下の罰」
Scope: ONLY the 三十万円以下 INCLUSIVE ceiling on the statutory amount (at most 300,000) in 地方税法 art. 356(1). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax356ThreeHundredThousandInclusive

open JapanTaxLaw.TaxFinance

/-- 「三十万円以下」 — statutory threshold literal 300_000; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 300_000

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 300_000)

end JapanTaxLaw.LocalTax356ThreeHundredThousandInclusive
