import JapanTaxLaw.TaxFinance

/-
# LocalTax295OneMillionThreeHundredFiftyThousandStrict — pinned clause 「額が百三十五万円を超える場合を除く。）」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 295, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|ba6b2e54c921f968a1f4185e66be13a4c54700ea812bffad1e999908deddf797.
原文逐語: 「額が百三十五万円を超える場合を除く。）」
Scope: ONLY the 百三十五万円を超える STRICT total-income threshold (1_350_000 yen, excluding the specified persons) in 地方税法 art. 295(1). The other literals, the 構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax295OneMillionThreeHundredFiftyThousandStrict

open JapanTaxLaw.TaxFinance

/-- 「百三十五万円を超える」 — statutory threshold literal 1_350_000; STRICT boundary. -/
def inScope (amount : Nat) : Prop := 1_350_000 < amount

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (1_350_000 < amount)

end JapanTaxLaw.LocalTax295OneMillionThreeHundredFiftyThousandStrict
