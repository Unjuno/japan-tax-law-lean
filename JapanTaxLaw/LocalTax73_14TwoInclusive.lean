import JapanTaxLaw.TaxFinance

/-
# LocalTax73_14TwoInclusive — pinned clause 「し、又は移転補償金に係る契約をした日から二年以内に、当該収用され、譲渡し、又は移転補償金」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 73_14 (ArticleTitle 「第七十三条の十四」), paragraph 7.
Raw: C:\Users\junny\japan-tax-law-lean\data\raw\325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|d134f8232976abf89a6ce46ebdf3fa17cb1f762613b258d7bfa816b8ec4e3758.
原文逐語: 「し、又は移転補償金に係る契約をした日から二年以内に、当該収用され、譲渡し、又は移転補償金」
Scope: ONLY the 二以内 INCLUSIVE ceiling on the standalone statutory literal 2 in 地方税法 art. 73_14(7), needle 「し、又は移転補償金に係る契約をした日から二年以内に、当該収用され、譲渡し、又は移転補償金」. All other literals, the 構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax73_14TwoInclusive

open JapanTaxLaw.TaxFinance

/-- 「二以内」 — statutory threshold literal 2; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 2

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 2)

end JapanTaxLaw.LocalTax73_14TwoInclusive
