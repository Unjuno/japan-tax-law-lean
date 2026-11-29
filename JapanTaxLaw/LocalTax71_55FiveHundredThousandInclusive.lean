import JapanTaxLaw.TaxFinance

/-
# LocalTax71_55FiveHundredThousandInclusive — pinned clause 「一五十万円以下の部分に相当」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 71_55, paragraph 5.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|7ce8b6e9f68eca4d39aacfb9ea8147077a45fd0e6283a84be7b9329017d4ceb7.
原文逐語: 「一五十万円以下の部分に相当」
Scope: ONLY the 五十万円以下 INCLUSIVE ceiling on the portion of the amount (the part at or below 500,000 yen, item 一) in 地方税法 art. 71_55(5). The 五十万円を超え三百万円以下 and 三百万円を超える brackets, the 百分のN rates and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax71_55FiveHundredThousandInclusive

open JapanTaxLaw.TaxFinance

/-- 「一五十万以下」 — statutory threshold literal 500_000; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 500_000

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 500_000)

end JapanTaxLaw.LocalTax71_55FiveHundredThousandInclusive
