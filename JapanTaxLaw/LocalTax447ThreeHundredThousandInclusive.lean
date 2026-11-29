import JapanTaxLaw.TaxFinance

/-
# LocalTax447ThreeHundredThousandInclusive — pinned clause 「違反行為をした者は、三十万円以下の罰金に処する。一前条第一項の規定による徴税吏員の帳簿書類そ」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 447, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|46d7c78f12f8721b6a78be1d3bed87d4270230d4b90ef64c48b9e4ebb50eab53.
原文逐語: 「違反行為をした者は、三十万円以下の罰金に処する。一前条第一項の規定による徴税吏員の帳簿書類そ」
Scope: ONLY the 三十万以下 INCLUSIVE ceiling on the statutory amount (at most 300,000) in 地方税法 art. 447(1). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax447ThreeHundredThousandInclusive

open JapanTaxLaw.TaxFinance

/-- 「三十万以下」 — statutory threshold literal 300_000; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 300_000

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 300_000)

end JapanTaxLaw.LocalTax447ThreeHundredThousandInclusive
