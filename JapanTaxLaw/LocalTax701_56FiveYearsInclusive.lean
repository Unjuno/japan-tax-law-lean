import JapanTaxLaw.TaxFinance

/-
# LocalTax701_56FiveYearsInclusive — pinned clause 「その違反行為をした者は、五年以下」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 701_56, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|5c3908d73fdff2e08900dc796eb25e56591162697ccbc62071a55ad7e80ac066.
原文逐語: 「その違反行為をした者は、五年以下」
Scope: ONLY the 五年以下 (imprisonment for at most five years for evading 事業所税 by improper means) INCLUSIVE ceiling in 地方税法 art. 701_56(1). The 百万円以下 fine, the 併科 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax701_56FiveYearsInclusive

open JapanTaxLaw.TaxFinance

/-- 「五以下」 — statutory threshold literal 5; INCLUSIVE boundary. -/
def inScope (years : Nat) : Prop := years <= 5

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (years : Nat) : Bool := decide (years <= 5)

end JapanTaxLaw.LocalTax701_56FiveYearsInclusive
