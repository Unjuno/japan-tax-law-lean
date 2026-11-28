import JapanTaxLaw.TaxFinance

/-
# LocalTax71_20_3TwoYearsInclusive — pinned clause 「相手方としてその違反行為をした者は、二年以下の拘禁刑若し」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 71_20, paragraph 3.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|ff2d44cf255ead4d3306d78f92df14a1c2418b330678256cbc84da033742b68c.
原文逐語: 「相手方としてその違反行為をした者は、二年以下の拘禁刑若し」
Scope: ONLY the 二年以下 (imprisonment for at most two years for the counterparty who knowingly dealt in the 利子割 evasion) INCLUSIVE ceiling in 地方税法 art. 71_20(3). The 百五十万円以下 fine, the 併科 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax71_20_3TwoYearsInclusive

open JapanTaxLaw.TaxFinance

/-- 「二年以下」 — statutory threshold literal 2; INCLUSIVE boundary. -/
def inScope (years : Nat) : Prop := years <= 2

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (years : Nat) : Bool := decide (years <= 2)

end JapanTaxLaw.LocalTax71_20_3TwoYearsInclusive
