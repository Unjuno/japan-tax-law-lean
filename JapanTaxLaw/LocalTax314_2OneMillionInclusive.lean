import JapanTaxLaw.TaxFinance

/-
# LocalTax314_2OneMillionInclusive — pinned clause 「得金額が百万円以下である配偶者」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 314_2, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|f120b30b98b879dfa246d9e100c1b7b3560fb763cc34ff918288f674ad5769d5.
原文逐語: 「得金額が百万円以下である配偶者」
Scope: ONLY the 百万以下 INCLUSIVE ceiling on the statutory amount (at most 1,000,000) in 地方税法 art. 314_2(1). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax314_2OneMillionInclusive

open JapanTaxLaw.TaxFinance

/-- 「百万以下」 — statutory threshold literal 1_000_000; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 1_000_000

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 1_000_000)

end JapanTaxLaw.LocalTax314_2OneMillionInclusive
