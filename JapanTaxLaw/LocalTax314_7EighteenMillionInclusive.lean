import JapanTaxLaw.TaxFinance

/-
# LocalTax314_7EighteenMillionInclusive — pinned clause 「超え千八百万円以下の金額」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 314_7, paragraph 11.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|c907df11b56470ec153048d827687b8c46e33528436c3dbdf75c5714c5f18ef4.
原文逐語: 「超え千八百万円以下の金額」
Scope: ONLY the 千八百万以下 INCLUSIVE ceiling on the statutory amount (at most 18,000,000) in 地方税法 art. 314_7(11). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax314_7EighteenMillionInclusive

open JapanTaxLaw.TaxFinance

/-- 「千八百万以下」 — statutory threshold literal 18_000_000; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 18_000_000

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 18_000_000)

end JapanTaxLaw.LocalTax314_7EighteenMillionInclusive
