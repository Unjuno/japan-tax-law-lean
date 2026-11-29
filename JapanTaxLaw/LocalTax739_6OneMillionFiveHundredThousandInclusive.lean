import JapanTaxLaw.TaxFinance

/-
# LocalTax739_6OneMillionFiveHundredThousandInclusive — pinned clause 「百五十万円以下の罰金に処し、又はこ」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 739_6, paragraph 3.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|91f6b870792ea02241dba73c6f1c7b12e667a1dac17a22b82eeea3f5351c969e.
原文逐語: 「百五十万円以下の罰金に処し、又はこ」
Scope: ONLY the 百五十万円以下 INCLUSIVE ceiling on the 罰金 (fine of at most 1,500,000 yen) in 地方税法 art. 739_6(3). The 二年以下の拘禁刑, the 構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax739_6OneMillionFiveHundredThousandInclusive

open JapanTaxLaw.TaxFinance

/-- 「百五十万以下」 — statutory threshold literal 1_500_000; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 1_500_000

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 1_500_000)

end JapanTaxLaw.LocalTax739_6OneMillionFiveHundredThousandInclusive
