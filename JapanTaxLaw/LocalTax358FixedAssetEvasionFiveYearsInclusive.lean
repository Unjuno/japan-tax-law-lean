import JapanTaxLaw.TaxFinance

/-
# LocalTax358FixedAssetEvasionFiveYearsInclusive — pinned clause 「不正の行為により固定資産税の全部又は一部を免れたときは、その違反行為をした者は、五年以下」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 358, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|a11d691a1a1002a73b4b9d398a48b301b45a67d6926b80fa22f3660c9fc99930.
原文逐語: 「不正の行為により固定資産税の全部又は一部を免れたときは、その違反行為をした者は、五年以下」
Scope: ONLY the 五年以下 (imprisonment for at most five years) INCLUSIVE ceiling in 地方税法 art. 358(1) for the 固定資産税 evasion offence. The 百万円以下 fine, the 併科 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax358FixedAssetEvasionFiveYearsInclusive

open JapanTaxLaw.TaxFinance

/-- 「五年以下」 — statutory threshold literal 5; INCLUSIVE boundary. -/
def inScope (years : Nat) : Prop := years <= 5

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (years : Nat) : Bool := decide (years <= 5)

end JapanTaxLaw.LocalTax358FixedAssetEvasionFiveYearsInclusive
