import JapanTaxLaw.TaxFinance

/-
# LocalTax74_28TwoYearsInclusive — pinned clause 「をした者は、二年以下の拘禁刑若し」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 74_28, paragraph 3.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|28df8134b79ada27a12be369d836e4cde9cd3b604afa23b37a9ac78c27bacf47.
原文逐語: 「をした者は、二年以下の拘禁刑若し」
Scope: ONLY the 二年以下 (an imprisonment term of at most two years for an accomplice to a たばこ税 violation) INCLUSIVE ceiling in 地方税法 art. 74_28(3). The 前二項の行為, the 第三者要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax74_28TwoYearsInclusive

open JapanTaxLaw.TaxFinance

/-- 「二以下」 — statutory threshold literal 2; INCLUSIVE boundary. -/
def inScope (years : Nat) : Prop := years <= 2

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (years : Nat) : Bool := decide (years <= 2)

end JapanTaxLaw.LocalTax74_28TwoYearsInclusive
