import JapanTaxLaw.TaxFinance

/-
# LocalTax314_2OldAnnuityPremiumAtMost40KInclusive — pinned clause 「を超え四万円以下である場合」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 314_2, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|68ba13ed8e560dca1b56d59e8db678a7e2f77d6e494c902e155cb8db1f74ce12.
原文逐語: 「を超え四万円以下である場合」
Scope: ONLY the 四万円以下 (old personal annuity premium total at most 40,000 yen) INCLUSIVE ceiling in 地方税法 art. 314_2(1) for the 旧個人年金保険料控除. The 一万五千円 floor, the 控除額算定 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax314_2OldAnnuityPremiumAtMost40KInclusive

open JapanTaxLaw.TaxFinance

/-- 「四万円以下」 — statutory threshold literal 40_000; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 40_000

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 40_000)

end JapanTaxLaw.LocalTax314_2OldAnnuityPremiumAtMost40KInclusive
