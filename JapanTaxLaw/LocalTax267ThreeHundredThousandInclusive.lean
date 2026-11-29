import JapanTaxLaw.TaxFinance

/-
# LocalTax267ThreeHundredThousandInclusive — pinned clause 「者は、三十万円以下の罰金に処」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 267, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|9ca07c751f424fa64738da12ec2fdb5c6a9a2a5a1f6d7fef43b8e176a08281f8.
原文逐語: 「者は、三十万円以下の罰金に処」
Scope: ONLY the 三十万以下 INCLUSIVE ceiling on the 罰金 (fine of at most 300_000 yen) in 地方税法 art. 267(1). The 違反行為の構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax267ThreeHundredThousandInclusive

open JapanTaxLaw.TaxFinance

/-- 「三十万以下」 — statutory threshold literal 300_000; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 300_000

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 300_000)

end JapanTaxLaw.LocalTax267ThreeHundredThousandInclusive
