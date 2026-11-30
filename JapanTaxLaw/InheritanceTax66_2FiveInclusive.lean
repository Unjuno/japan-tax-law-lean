import JapanTaxLaw.TaxFinance

/-
# InheritanceTax66_2FiveInclusive — pinned clause 「ロ被相続人の相続の開始前五年以内において当該被相続人に係」

Pinned: law 325AC0000000073 (相続税法), revision 325AC0000000073_20260401_506AC0000000008,
article Num 66_2 (ArticleTitle 「第六十六条の二」), paragraph 2.
Raw: C:\Users\junny\japan-tax-law-lean\data\raw\325AC0000000073_20260401_506AC0000000008.law.json (SHA-256 c01bb9be910ce849c82e26f1dd5d262ddf5bb55a1bf042512451460f275043a7). Normative unit: NORM|af03b88f159db147cd48fa520a98d0bbf3df36f19281b1f9151dab3c7c7a9a3d.
原文逐語: 「ロ被相続人の相続の開始前五年以内において当該被相続人に係」
Scope: ONLY the 五以内 INCLUSIVE ceiling on the standalone statutory literal 5 in 相続税法 art. 66_2(2), needle 「ロ被相続人の相続の開始前五年以内において当該被相続人に係」. All other literals, the 構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.InheritanceTax66_2FiveInclusive

open JapanTaxLaw.TaxFinance

/-- 「五以内」 — statutory threshold literal 5; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 5

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 5)

end JapanTaxLaw.InheritanceTax66_2FiveInclusive
