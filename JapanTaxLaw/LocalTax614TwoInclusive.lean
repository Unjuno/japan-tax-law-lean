import JapanTaxLaw.TaxFinance

/-
# LocalTax614TwoInclusive — pinned clause 「となつたときは、その相手方としてその違反行為をした者は、二年以下の拘禁」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 614, paragraph 3.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|94c4d1eaed4e8655cc2518b782051d53097b009e465d09d75950e696b16c6ed7.
原文逐語: 「となつたときは、その相手方としてその違反行為をした者は、二年以下の拘禁」
Scope: ONLY the 二年以下 INCLUSIVE ceiling on the 拘禁刑 (imprisonment for at most two years) in 地方税法 art. 614(3). The 百五十万円以下の罰金, the 違反行為の構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax614TwoInclusive

open JapanTaxLaw.TaxFinance

/-- 「二以下」 — statutory threshold literal 2; INCLUSIVE boundary. -/
def inScope (years : Nat) : Prop := years <= 2

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (years : Nat) : Bool := decide (years <= 2)

end JapanTaxLaw.LocalTax614TwoInclusive
