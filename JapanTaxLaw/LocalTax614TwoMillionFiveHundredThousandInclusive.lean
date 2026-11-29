import JapanTaxLaw.TaxFinance

/-
# LocalTax614TwoMillionFiveHundredThousandInclusive — pinned clause 「しくは二百五十万円以下の罰金に処し」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 614, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|4a3086f01a3ad4552fed278d8f11c8735df745e6b113c0a9f3494d4a7d44d071.
原文逐語: 「しくは二百五十万円以下の罰金に処し」
Scope: ONLY the 二百五十万円以下 INCLUSIVE ceiling on the 罰金 (fine of at most 2,500,000 yen) in 地方税法 art. 614(1). The 滞納処分費増大行為の構成要件, the 拘禁刑 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax614TwoMillionFiveHundredThousandInclusive

open JapanTaxLaw.TaxFinance

/-- 「二百五十万以下」 — statutory threshold literal 2_500_000; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 2_500_000

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 2_500_000)

end JapanTaxLaw.LocalTax614TwoMillionFiveHundredThousandInclusive
