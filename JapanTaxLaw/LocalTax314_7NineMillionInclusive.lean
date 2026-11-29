import JapanTaxLaw.TaxFinance

/-
# LocalTax314_7NineMillionInclusive — pinned clause 「円を超え九百万円以下の金額」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 314_7, paragraph 11.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|359c84ba6da385421caaf1bd93e7d8e7a4bf4de50b979062cfaf895e6b769bf1.
原文逐語: 「円を超え九百万円以下の金額」
Scope: ONLY the 九百万以下 INCLUSIVE ceiling on the statutory amount (at most 9,000,000) in 地方税法 art. 314_7(11). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax314_7NineMillionInclusive

open JapanTaxLaw.TaxFinance

/-- 「九百万以下」 — statutory threshold literal 9_000_000; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 9_000_000

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 9_000_000)

end JapanTaxLaw.LocalTax314_7NineMillionInclusive
