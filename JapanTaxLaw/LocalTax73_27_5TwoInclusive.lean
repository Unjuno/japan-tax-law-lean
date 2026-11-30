import JapanTaxLaw.TaxFinance

/-
# LocalTax73_27_5TwoInclusive — pinned clause 「同条第二項中「当該取得の日から二年以内」とあるのは「建築施設の部分の」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 73_27_5 (ArticleTitle 「第七十三条の二十七の五」), paragraph 2.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|66c6b4acd801285188ecc1c3a9a8f0c51c41ea594cd0ed21c851b57faa0b4225.
原文逐語: 「同条第二項中「当該取得の日から二年以内」とあるのは「建築施設の部分の」
Scope: ONLY the 二以内 INCLUSIVE ceiling on the standalone statutory literal 2 in 地方税法 art. 73_27_5(2), needle 「同条第二項中「当該取得の日から二年以内」とあるのは「建築施設の部分の」. All other literals, the 構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax73_27_5TwoInclusive

open JapanTaxLaw.TaxFinance

/-- 「二以内」 — statutory threshold literal 2; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 2

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 2)

end JapanTaxLaw.LocalTax73_27_5TwoInclusive
