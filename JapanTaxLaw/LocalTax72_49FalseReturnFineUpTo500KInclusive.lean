import JapanTaxLaw.TaxFinance

/-
# LocalTax72_49FalseReturnFineUpTo500KInclusive — pinned clause 「前条第五項に規定する更正請求書に偽りの記載をして関係道府県知事に提出したときは、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 72_49, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|e20bf30f3316b492c3f5e400c0c66213448a7d23abf994a7294f4ef50c764615.
原文逐語: 「前条第五項に規定する更正請求書に偽りの記載をして関係道府県知事に提出したときは、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。」
Scope: ONLY the 五十万円以下 (fine <= 500000) INCLUSIVE fine ceiling for filing a false 更正請求書 under 地方税法 art. 72_49(1). The 一年以下の拘禁刑 imprisonment limb, the 偽りの記載 conduct element and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax72_49FalseReturnFineUpTo500KInclusive

open JapanTaxLaw.TaxFinance

/-- 「五十万円以下」 — statutory threshold literal 500_000; INCLUSIVE boundary. -/
def inScope (fine : Nat) : Prop := fine <= 500_000

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (fine : Nat) : Bool := decide (fine <= 500_000)

end JapanTaxLaw.LocalTax72_49FalseReturnFineUpTo500KInclusive
