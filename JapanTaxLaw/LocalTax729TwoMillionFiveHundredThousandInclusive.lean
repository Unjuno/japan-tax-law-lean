import JapanTaxLaw.TaxFinance

/-
# LocalTax729TwoMillionFiveHundredThousandInclusive — pinned clause 「禁刑若しくは二百五十万円以下の罰金」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 729, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|65acd9a8dda37bdb1105d6a52bbe8be055fa6dc6eee9d3fb3f965090e7453129.
原文逐語: 「禁刑若しくは二百五十万円以下の罰金」
Scope: ONLY the 二百五十万円以下 INCLUSIVE ceiling on the 罰金 (fine of at most 2,500,000 yen) in 地方税法 art. 729(1). The 拘禁刑, the 滞納処分執行免避行為の構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax729TwoMillionFiveHundredThousandInclusive

open JapanTaxLaw.TaxFinance

/-- 「二百五十万以下」 — statutory threshold literal 2_500_000; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 2_500_000

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 2_500_000)

end JapanTaxLaw.LocalTax729TwoMillionFiveHundredThousandInclusive
