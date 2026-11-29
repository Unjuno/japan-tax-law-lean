import JapanTaxLaw.TaxFinance

/-
# LocalTax152ThreeHundredThousandInclusive — pinned clause 「を受けたときは、その違反行為をした者は、三十万円以下の罰金に処す」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 152, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|19976396f25451168dba942ecbcf46ece825e70d1a26b2f9afc14de9f0aa603d.
原文逐語: 「を受けたときは、その違反行為をした者は、三十万円以下の罰金に処す」
Scope: ONLY the 三十万円以下 INCLUSIVE ceiling on the 罰金 (fine of at most 300,000 yen) in 地方税法 art. 152(1). The 違反行為の構成要件, the 拘禁刑 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax152ThreeHundredThousandInclusive

open JapanTaxLaw.TaxFinance

/-- 「三十万以下」 — statutory threshold literal 300_000; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 300_000

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 300_000)

end JapanTaxLaw.LocalTax152ThreeHundredThousandInclusive
