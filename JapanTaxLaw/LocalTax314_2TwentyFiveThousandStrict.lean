import JapanTaxLaw.TaxFinance

/-
# LocalTax314_2TwentyFiveThousandStrict — pinned clause 「額が二万五千円を超える場合には、二万五千円）」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 314_2, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|e5ab42239c7068f318df902c5457dbb7c9c5d490bc9ef91225638b0aff53f4df.
原文逐語: 「額が二万五千円を超える場合には、二万五千円）」
Scope: ONLY the 二万五千円を超える STRICT cap on the 地震保険料控除額 (the 25_000 yen cap in the earthquake-insurance-premium deduction) in 地方税法 art. 314_2(1). The other literals, the 構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax314_2TwentyFiveThousandStrict

open JapanTaxLaw.TaxFinance

/-- 「二万五千円を超える」 — statutory threshold literal 25_000; STRICT boundary. -/
def inScope (amount : Nat) : Prop := 25_000 < amount

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (25_000 < amount)

end JapanTaxLaw.LocalTax314_2TwentyFiveThousandStrict
