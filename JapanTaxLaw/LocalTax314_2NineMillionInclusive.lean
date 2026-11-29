import JapanTaxLaw.TaxFinance

/-
# LocalTax314_2NineMillionInclusive — pinned clause 「計所得金額が九百万円以下である場合」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 314_2, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|2f4b77f3f5ac11f807d2a4b98dd6d9995fad3d735b87a5aba237c64368ba5cb5.
原文逐語: 「計所得金額が九百万円以下である場合」
Scope: ONLY the 九百万円以下 INCLUSIVE ceiling on 合計所得金額 (total income not exceeding 9,000,000 yen) in 地方税法 art. 314_2(1). The 所得控除額算定, the 保険料区分 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax314_2NineMillionInclusive

open JapanTaxLaw.TaxFinance

/-- 「九百万以下」 — statutory threshold literal 9_000_000; INCLUSIVE boundary. -/
def inScope (income : Nat) : Prop := income <= 9_000_000

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (income : Nat) : Bool := decide (income <= 9_000_000)

end JapanTaxLaw.LocalTax314_2NineMillionInclusive
