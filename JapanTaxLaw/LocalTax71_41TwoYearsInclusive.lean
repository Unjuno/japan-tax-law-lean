import JapanTaxLaw.TaxFinance

/-
# LocalTax71_41TwoYearsInclusive — pinned clause 「その相手方としてその違反行為をした者は、二年以下」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 71_41, paragraph 3.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|64be7e2debe7955e2e3445a80470a9c23eeecb9222cf8660dfd5ce8661b47f95.
原文逐語: 「その相手方としてその違反行為をした者は、二年以下」
Scope: ONLY the 二年以下 (imprisonment for at most two years for an informed counterparty) INCLUSIVE ceiling in 地方税法 art. 71_41(3). The 百五十万円以下 fine, the 併科 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax71_41TwoYearsInclusive

open JapanTaxLaw.TaxFinance

/-- 「二以下」 — statutory threshold literal 2; INCLUSIVE boundary. -/
def inScope (years : Nat) : Prop := years <= 2

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (years : Nat) : Bool := decide (years <= 2)

end JapanTaxLaw.LocalTax71_41TwoYearsInclusive
