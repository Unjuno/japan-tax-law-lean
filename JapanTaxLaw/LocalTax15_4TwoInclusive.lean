import JapanTaxLaw.TaxFinance

/-
# LocalTax15_4TwoInclusive — pinned clause 「を猶予するものとする。一二以上の道府県又は市町村におい」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 15_4 (ArticleTitle 「第十五条の四」), paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|ade0edf60b21f1e517e38f227b1557b83adb869bde52f333ee9fa5bd83009c1d.
原文逐語: 「を猶予するものとする。一二以上の道府県又は市町村におい」
Scope: ONLY the 二以上 INCLUSIVE ceiling on the standalone statutory literal 2 in 地方税法 art. 15_4(1), needle 「を猶予するものとする。一二以上の道府県又は市町村におい」. All other literals, the 構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax15_4TwoInclusive

open JapanTaxLaw.TaxFinance

/-- 「二以上」 — statutory threshold literal 2; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := 2 <= amount

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (2 <= amount)

end JapanTaxLaw.LocalTax15_4TwoInclusive
