import JapanTaxLaw.TaxFinance

/-
# LocalTax483FiveHundredThousandInclusiveAlt — pinned clause 「る。一五十万円以下の部分に」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 483, paragraph 4.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|1848578348bc634576f176ee5c92ac894fec931cb2c923ea0a360a03b76be049.
原文逐語: 「る。一五十万円以下の部分に」
Scope: ONLY the 一五十万以下 INCLUSIVE ceiling on the statutory amount (at most 500,000) in 地方税法 art. 483(4). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax483FiveHundredThousandInclusiveAlt

open JapanTaxLaw.TaxFinance

/-- 「一五十万以下」 — statutory threshold literal 500_000; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 500_000

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 500_000)

end JapanTaxLaw.LocalTax483FiveHundredThousandInclusiveAlt
