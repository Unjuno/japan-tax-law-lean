import JapanTaxLaw.TaxFinance

/-
# LocalTax72_57_2ThreeMonthsInclusive — pinned clause 「その猶予の期間が三月以内である場合又は担保を徴することができない」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 72_57_2, paragraph 2.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|710106ae103c8de229fae30931206a5bdd904fd5efe244dcc6459223440a00d9.
原文逐語: 「その猶予の期間が三月以内である場合又は担保を徴することができない」
Scope: ONLY the 三月以内 (within three months) INCLUSIVE period ceiling for the 徴収の猶予 in 地方税法 art. 72_57_2(2). The 担保徴収要件, the 百万円以下 tax-amount exception and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax72_57_2ThreeMonthsInclusive

open JapanTaxLaw.TaxFinance

/-- 「三以内」 — statutory threshold literal 3; INCLUSIVE boundary. -/
def inScope (months : Nat) : Prop := months <= 3

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (months : Nat) : Bool := decide (months <= 3)

end JapanTaxLaw.LocalTax72_57_2ThreeMonthsInclusive
