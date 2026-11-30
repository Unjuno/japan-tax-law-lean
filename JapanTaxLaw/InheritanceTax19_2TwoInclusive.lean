import JapanTaxLaw.TaxFinance

/-
# InheritanceTax19_2TwoInclusive — pinned clause 「額をもつてその納付すべき相続税額とし、第一号に掲げる金額が第二号に掲げる金額以下であるときは、その納付すべき相続税額は、ないものとする。一当」

Pinned: law 325AC0000000073 (相続税法), revision 325AC0000000073_20260401_506AC0000000008,
article Num 19_2 (ArticleTitle 「第十九条の二」), paragraph 1.
Raw: data/raw/325AC0000000073_20260401_506AC0000000008.law.json (SHA-256 c01bb9be910ce849c82e26f1dd5d262ddf5bb55a1bf042512451460f275043a7). Normative unit: NORM|18981657de40574c43cd5690640109c3ce69f5f7afc14bd2409298410193f841.
原文逐語: 「額をもつてその納付すべき相続税額とし、第一号に掲げる金額が第二号に掲げる金額以下であるときは、その納付すべき相続税額は、ないものとする。一当」
Scope: ONLY the 二以下 INCLUSIVE ceiling on the standalone statutory literal 2 in 相続税法 art. 19_2(1), needle 「額をもつてその納付すべき相続税額とし、第一号に掲げる金額が第二号に掲げる金額以下であるときは、その納付すべき相続税額は、ないものとする。一当」. All other literals, the 構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.InheritanceTax19_2TwoInclusive

open JapanTaxLaw.TaxFinance

/-- 「二以下」 — statutory threshold literal 2; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 2

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 2)

end JapanTaxLaw.InheritanceTax19_2TwoInclusive
