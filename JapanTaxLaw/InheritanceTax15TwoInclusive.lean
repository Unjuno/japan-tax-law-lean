import JapanTaxLaw.TaxFinance

/-
# InheritanceTax15TwoInclusive — pinned clause 「養子の数が二人以上である場合二人」

Pinned: law 325AC0000000073 (相続税法), revision 325AC0000000073_20260401_506AC0000000008,
article Num 15 (ArticleTitle 「第十五条」), paragraph 2.
Raw: data/raw/325AC0000000073_20260401_506AC0000000008.law.json (SHA-256 c01bb9be910ce849c82e26f1dd5d262ddf5bb55a1bf042512451460f275043a7). Normative unit: NORM|d35e46f8150b91ada08c2e6e607a945933f692f1fb434027409a4c741f9d8b46.
原文逐語: 「養子の数が二人以上である場合二人」
Scope: ONLY the 二以上 INCLUSIVE ceiling on the standalone statutory literal 2 in 相続税法 art. 15(2), needle 「養子の数が二人以上である場合二人」. All other literals, the 構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.InheritanceTax15TwoInclusive

open JapanTaxLaw.TaxFinance

/-- 「二以上」 — statutory threshold literal 2; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := 2 <= amount

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (2 <= amount)

end JapanTaxLaw.InheritanceTax15TwoInclusive
