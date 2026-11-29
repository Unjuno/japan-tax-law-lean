import JapanTaxLaw.TaxFinance

/-
# LocalTax301ThreeHundredThousandInclusive — pinned clause 「項の認定を受けたときは、その違反行為をした者は、三十万円以下」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 301, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|e1148f76943f55d61e587924c68a3f6f5e43ebf2119577f12f42a105a8d2c67b.
原文逐語: 「項の認定を受けたときは、その違反行為をした者は、三十万円以下」
Scope: ONLY the 三十万以下 INCLUSIVE ceiling on the 罰金 (fine of at most 300_000 yen) in 地方税法 art. 301(1). The other literals (incl. 一年以下), the 構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax301ThreeHundredThousandInclusive

open JapanTaxLaw.TaxFinance

/-- 「三十万以下」 — statutory threshold literal 300_000; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 300_000

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 300_000)

end JapanTaxLaw.LocalTax301ThreeHundredThousandInclusive
