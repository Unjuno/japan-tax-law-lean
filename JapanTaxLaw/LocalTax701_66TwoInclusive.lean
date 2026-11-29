import JapanTaxLaw.TaxFinance

/-
# LocalTax701_66TwoInclusive — pinned clause 「、二年以下の拘禁刑若しくは」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 701_66, paragraph 3.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|47b4f388ae7698ea54e3ae6570991988f7f84ffeba87349c47c3a9b0a39a764a.
原文逐語: 「、二年以下の拘禁刑若しくは」
Scope: ONLY the 二年以下 INCLUSIVE ceiling on the 拘禁刑 (imprisonment for at most two years) in 地方税法 art. 701_66(3). The 百五十万円以下の罰金, the 相手方の構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax701_66TwoInclusive

open JapanTaxLaw.TaxFinance

/-- 「二以下」 — statutory threshold literal 2; INCLUSIVE boundary. -/
def inScope (years : Nat) : Prop := years <= 2

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (years : Nat) : Bool := decide (years <= 2)

end JapanTaxLaw.LocalTax701_66TwoInclusive
