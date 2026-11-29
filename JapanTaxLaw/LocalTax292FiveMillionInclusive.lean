import JapanTaxLaw.TaxFinance

/-
# LocalTax292FiveMillionInclusive — pinned clause 「金額が五百万円以下であること。」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 292, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|4f915aeee769f2cf4d4e0d738bbd2f8b97c672d795adfa393ca8ff7ca968c7c2.
原文逐語: 「金額が五百万円以下であること。」
Scope: ONLY the 五百万円以下 INCLUSIVE ceiling on the 前年の合計所得金額 (prior-year total income of at most 5,000,000 yen) in 地方税法 art. 292(1). The other 寡婦控除 requirements and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax292FiveMillionInclusive

open JapanTaxLaw.TaxFinance

/-- 「五百万以下」 — statutory threshold literal 5_000_000; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 5_000_000

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 5_000_000)

end JapanTaxLaw.LocalTax292FiveMillionInclusive
