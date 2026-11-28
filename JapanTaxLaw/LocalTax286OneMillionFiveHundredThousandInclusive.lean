import JapanTaxLaw.TaxFinance

/-
# LocalTax286OneMillionFiveHundredThousandInclusive — pinned clause 「百五十万円以下の罰金に処し、又はこれを併科する。」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 286, paragraph 3.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|86cd95b5e8dd74d9c32614e7b4c980ef37d33c520dbb04fe5a502e7bc5484ebd.
原文逐語: 「百五十万円以下の罰金に処し、又はこれを併科する。」
Scope: ONLY the 百五十万円以下 (a fine of at most 1,500,000 yen for an accomplice to a 法定外普通税 violation) INCLUSIVE ceiling in 地方税法 art. 286(3). The 二年以下の拘禁刑, the 前二項の行為 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax286OneMillionFiveHundredThousandInclusive

open JapanTaxLaw.TaxFinance

/-- 「百五十万以下」 — statutory threshold literal 1_500_000; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 1_500_000

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 1_500_000)

end JapanTaxLaw.LocalTax286OneMillionFiveHundredThousandInclusive
