import JapanTaxLaw.TaxFinance

/-
# LocalTax321_8TenInclusive — pinned clause 「び次項において「被合併法人等」という。）の当該適格合併の日前十年以内に開始し、又は当該残余財産の確定の日の翌日前十年以内に開始し」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 321_8 (ArticleTitle 「第三百二十一条の八」), paragraph 15.
Raw: C:\Users\junny\japan-tax-law-lean\data\raw\325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|c6283cf2a1e2b874d8ba1063ca34cd7cca703a4139abaeec9762a90797945c48.
原文逐語: 「び次項において「被合併法人等」という。）の当該適格合併の日前十年以内に開始し、又は当該残余財産の確定の日の翌日前十年以内に開始し」
Scope: ONLY the 十以内 INCLUSIVE ceiling on the standalone statutory literal 10 in 地方税法 art. 321_8(15), needle 「び次項において「被合併法人等」という。）の当該適格合併の日前十年以内に開始し、又は当該残余財産の確定の日の翌日前十年以内に開始し」. All other literals, the 構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax321_8TenInclusive

open JapanTaxLaw.TaxFinance

/-- 「十以内」 — statutory threshold literal 10; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 10

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 10)

end JapanTaxLaw.LocalTax321_8TenInclusive
