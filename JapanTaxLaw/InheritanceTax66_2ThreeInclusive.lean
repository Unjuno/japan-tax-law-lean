import JapanTaxLaw.TaxFinance

/-
# InheritanceTax66_2ThreeInclusive — pinned clause 「を超える期間の合計が三年以上であること。」

Pinned: law 325AC0000000073 (相続税法), revision 325AC0000000073_20260401_506AC0000000008,
article Num 66_2 (ArticleTitle 「第六十六条の二」), paragraph 2.
Raw: data/raw/325AC0000000073_20260401_506AC0000000008.law.json (SHA-256 c01bb9be910ce849c82e26f1dd5d262ddf5bb55a1bf042512451460f275043a7). Normative unit: NORM|53b4d354de6dac22b64b451d6adaeca048bbaa0aa09ea9cb106c945debd89221.
原文逐語: 「を超える期間の合計が三年以上であること。」
Scope: ONLY the 三以上 INCLUSIVE ceiling on the standalone statutory literal 3 in 相続税法 art. 66_2(2), needle 「を超える期間の合計が三年以上であること。」. All other literals, the 構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.InheritanceTax66_2ThreeInclusive

open JapanTaxLaw.TaxFinance

/-- 「三以上」 — statutory threshold literal 3; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := 3 <= amount

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (3 <= amount)

end JapanTaxLaw.InheritanceTax66_2ThreeInclusive
