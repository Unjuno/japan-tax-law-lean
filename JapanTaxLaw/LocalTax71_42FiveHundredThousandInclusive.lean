import JapanTaxLaw.TaxFinance

/-
# LocalTax71_42FiveHundredThousandInclusive — pinned clause 「刑又は五十万円以下の罰金に処す」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 71_42, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|786d35cf9664a6fd26737de6e4cbe2c0b0ae2aabc96e64bf33eaf83ebf8cb8fe.
原文逐語: 「刑又は五十万円以下の罰金に処す」
Scope: ONLY the 五十万円以下 INCLUSIVE ceiling on the 罰金 (fine of at most 500,000 yen) in 地方税法 art. 71_42(1). The 拘禁刑, the 違反行為の構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax71_42FiveHundredThousandInclusive

open JapanTaxLaw.TaxFinance

/-- 「五十万以下」 — statutory threshold literal 500_000; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 500_000

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 500_000)

end JapanTaxLaw.LocalTax71_42FiveHundredThousandInclusive
