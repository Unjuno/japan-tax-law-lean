import JapanTaxLaw.TaxFinance

/-
# LocalTax201ThreeYearsInclusive — pinned clause 「たときは、その者は、三年以下」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 201, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|b55dd575cc5a5a4d8d01bd7b48f717f59b8177c121327ffe462342b4e10ec140.
原文逐語: 「たときは、その者は、三年以下」
Scope: ONLY the 三年以下 (an imprisonment term of at most three years for concealing property to evade 鉱区税 collection) INCLUSIVE ceiling in 地方税法 art. 201(1). The 財産隠蔽手段, the 罰金 amount and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax201ThreeYearsInclusive

open JapanTaxLaw.TaxFinance

/-- 「三以下」 — statutory threshold literal 3; INCLUSIVE boundary. -/
def inScope (years : Nat) : Prop := years <= 3

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (years : Nat) : Bool := decide (years <= 3)

end JapanTaxLaw.LocalTax201ThreeYearsInclusive
