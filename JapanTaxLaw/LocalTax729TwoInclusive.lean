import JapanTaxLaw.TaxFinance

/-
# LocalTax729TwoInclusive — pinned clause 「者は、二年以下の拘禁刑」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 729, paragraph 3.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|b5b82058333b3b7fc973381ea990b91b3d78a9c4e247e03144dfc38226d51873.
原文逐語: 「者は、二年以下の拘禁刑」
Scope: ONLY the 二以下 INCLUSIVE threshold on the statutory subject in 地方税法 art. 729(3). The other literals, the 構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax729TwoInclusive

open JapanTaxLaw.TaxFinance

/-- 「二以下」 — statutory threshold literal 2; INCLUSIVE boundary. -/
def inScope (years : Nat) : Prop := years <= 2

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (years : Nat) : Bool := decide (years <= 2)

end JapanTaxLaw.LocalTax729TwoInclusive
