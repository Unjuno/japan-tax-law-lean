import JapanTaxLaw.TaxFinance

/-
# LocalTax74_15FiveHundredThousandStrict — pinned clause 「五十万円を超える場合には」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 74_15, paragraph 5.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|43e9bad346dfd146f7acf5c835cdf5cc5aeff3bd9649f132be63cd2f95c17144.
原文逐語: 「五十万円を超える場合には」
Scope: ONLY the 五十万を超える STRICT ceiling on the statutory amount (at most 500,000) in 地方税法 art. 74_15(5). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax74_15FiveHundredThousandStrict

open JapanTaxLaw.TaxFinance

/-- 「五十万を超える」 — statutory threshold literal 500_000; STRICT boundary. -/
def inScope (amount : Nat) : Prop := 500_000 < amount

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (500_000 < amount)

end JapanTaxLaw.LocalTax74_15FiveHundredThousandStrict
