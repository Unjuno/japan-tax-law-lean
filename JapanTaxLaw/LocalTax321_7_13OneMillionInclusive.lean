import JapanTaxLaw.TaxFinance

/-
# LocalTax321_7_13OneMillionInclusive — pinned clause 「その猶予に係る税額が百万円以下」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 321_7_13, paragraph 2.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|1d5844cf814642b97f7190ccf77ef3a2c4f400ad9d81dbe2b0836b330b18e008.
原文逐語: 「その猶予に係る税額が百万円以下」
Scope: ONLY the 百万円以下 (tax amount of at most 1,000,000 yen, an exception to the 担保 requirement for a 納税延期) INCLUSIVE ceiling in 地方税法 art. 321_7_13(2). The 三月以内 period, the 特別の事情 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax321_7_13OneMillionInclusive

open JapanTaxLaw.TaxFinance

/-- 「百万以下」 — statutory threshold literal 1_000_000; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 1_000_000

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 1_000_000)

end JapanTaxLaw.LocalTax321_7_13OneMillionInclusive
