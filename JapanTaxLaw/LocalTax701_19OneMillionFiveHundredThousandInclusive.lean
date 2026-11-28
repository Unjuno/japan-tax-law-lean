import JapanTaxLaw.TaxFinance

/-
# LocalTax701_19OneMillionFiveHundredThousandInclusive — pinned clause 「以下の拘禁刑若しくは百五十万円以下の罰金に処し」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 701_19, paragraph 3.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|b26858c213d939b9c4c9f39560deca0be8966126befe4c44d7707f6cbcda8681.
原文逐語: 「以下の拘禁刑若しくは百五十万円以下の罰金に処し」
Scope: ONLY the 百五十万円以下 (a fine of at most 1,500,000 yen for an accomplice to the offence in 前二項) INCLUSIVE ceiling in 地方税法 art. 701_19(3). The 二年以下の拘禁刑, the 前二項の行為 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax701_19OneMillionFiveHundredThousandInclusive

open JapanTaxLaw.TaxFinance

/-- 「百五十万以下」 — statutory threshold literal 1_500_000; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 1_500_000

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 1_500_000)

end JapanTaxLaw.LocalTax701_19OneMillionFiveHundredThousandInclusive
