import JapanTaxLaw.TaxFinance

/-
# LocalTax461ThreeYearsInclusive — pinned clause 「、その者は、三年以下の拘禁刑若し」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 461, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|1564272958735451890bd3fc96acc7ab805236273b7169ff169994539a063632.
原文逐語: 「、その者は、三年以下の拘禁刑若し」
Scope: ONLY the 三年以下 (an imprisonment term of at most three years for concealing property to evade 軽自動車税 collection) INCLUSIVE ceiling in 地方税法 art. 461(1). The 財産隠蔽手段, the 罰金 amount and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax461ThreeYearsInclusive

open JapanTaxLaw.TaxFinance

/-- 「三以下」 — statutory threshold literal 3; INCLUSIVE boundary. -/
def inScope (years : Nat) : Prop := years <= 3

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (years : Nat) : Bool := decide (years <= 3)

end JapanTaxLaw.LocalTax461ThreeYearsInclusive
