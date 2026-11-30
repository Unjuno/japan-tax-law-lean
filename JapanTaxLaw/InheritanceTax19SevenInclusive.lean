import JapanTaxLaw.TaxFinance

/-
# InheritanceTax19SevenInclusive — pinned clause 「七年以内に当該相続に」

Pinned: law 325AC0000000073 (相続税法), revision 325AC0000000073_20260401_506AC0000000008,
article Num 19 (ArticleTitle 「第十九条」), paragraph 1.
Raw: C:\Users\junny\japan-tax-law-lean\data\raw\325AC0000000073_20260401_506AC0000000008.law.json (SHA-256 c01bb9be910ce849c82e26f1dd5d262ddf5bb55a1bf042512451460f275043a7). Normative unit: NORM|5516848edbb7f5724c02b0141483fea8ef899ac593f2f53c9f5391cf56330214.
原文逐語: 「七年以内に当該相続に」
Scope: ONLY the 七以内 INCLUSIVE ceiling on the standalone statutory literal 7 in 相続税法 art. 19(1), needle 「七年以内に当該相続に」. All other literals, the 構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.InheritanceTax19SevenInclusive

open JapanTaxLaw.TaxFinance

/-- 「七以内」 — statutory threshold literal 7; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 7

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 7)

end JapanTaxLaw.InheritanceTax19SevenInclusive
