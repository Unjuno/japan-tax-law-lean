import JapanTaxLaw.TaxFinance

/-
# LocalTax314_2TwentyFourMillionInclusive — pinned clause 「の合計所得金額が二千四百万円以下」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 314_2, paragraph 2.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|e06d0de058ca0e7f8375abcf5ee0e697038cfb570323b560c14daadb3ac29745.
原文逐語: 「の合計所得金額が二千四百万円以下」
Scope: ONLY the 二千四百万以下 INCLUSIVE ceiling on the statutory amount (at most 24,000,000) in 地方税法 art. 314_2(2). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax314_2TwentyFourMillionInclusive

open JapanTaxLaw.TaxFinance

/-- 「二千四百万以下」 — statutory threshold literal 24_000_000; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 24_000_000

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 24_000_000)

end JapanTaxLaw.LocalTax314_2TwentyFourMillionInclusive
