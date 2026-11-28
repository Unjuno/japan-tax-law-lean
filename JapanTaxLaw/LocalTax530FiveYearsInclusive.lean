import JapanTaxLaw.TaxFinance

/-
# LocalTax530FiveYearsInclusive — pinned clause 「鉱産税の全部又は一部を免れたときは、その違反行為をした者は、五年以下」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 530, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|0a59842adbde0d45e577486d4f5fc1b82226c3b115495867c3b9562269f7233a.
原文逐語: 「鉱産税の全部又は一部を免れたときは、その違反行為をした者は、五年以下」
Scope: ONLY the 五年以下 (imprisonment for at most five years for 鉱産税 evasion) INCLUSIVE ceiling in 地方税法 art. 530(1). The 千万円以下 fine, the 併科 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax530FiveYearsInclusive

open JapanTaxLaw.TaxFinance

/-- 「五年以下」 — statutory threshold literal 5; INCLUSIVE boundary. -/
def inScope (years : Nat) : Prop := years <= 5

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (years : Nat) : Bool := decide (years <= 5)

end JapanTaxLaw.LocalTax530FiveYearsInclusive
