import JapanTaxLaw.TaxFinance

/-
# LocalTax701_61ThreeMillionInclusive — pinned clause 「三百万円以下の部分に相当」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 701_61, paragraph 4.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|1f7efe929f5a848e97ff9756868a0d3e526a2903eaf75648e32450517737c1e7.
原文逐語: 「三百万円以下の部分に相当」
Scope: ONLY the 三百万円以下 INCLUSIVE ceiling on the portion of the amount (the part at or below 3,000,000 yen) in 地方税法 art. 701_61(4). The 五十万円を超える lower bound, the 算出式 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax701_61ThreeMillionInclusive

open JapanTaxLaw.TaxFinance

/-- 「三百万以下」 — statutory threshold literal 3_000_000; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 3_000_000

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 3_000_000)

end JapanTaxLaw.LocalTax701_61ThreeMillionInclusive
