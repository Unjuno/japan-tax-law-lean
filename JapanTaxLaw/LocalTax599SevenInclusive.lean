import JapanTaxLaw.TaxFinance

/-
# LocalTax599SevenInclusive — pinned clause 「七月一日前一年以内に基準面積以上の土地を取得」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 599 (ArticleTitle 「第五百九十九条」), paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|5c0f12d7abae26350303847ab96c253f10470322c397672d51c27e98d8f84697.
原文逐語: 「七月一日前一年以内に基準面積以上の土地を取得」
Scope: ONLY the 七以上 INCLUSIVE ceiling on the standalone statutory literal 7 in 地方税法 art. 599(1), needle 「七月一日前一年以内に基準面積以上の土地を取得」. All other literals, the 構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax599SevenInclusive

open JapanTaxLaw.TaxFinance

/-- 「七以上」 — statutory threshold literal 7; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := 7 <= amount

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (7 <= amount)

end JapanTaxLaw.LocalTax599SevenInclusive
