import JapanTaxLaw.TaxFinance

/-
# LocalTax733_18FiveHundredThousandInclusiveAlt — pinned clause 「算した金額の合計額を控除した金額とする。一五十万円以下の部分に相」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 733_18, paragraph 5.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|080e003f431eab34bf3def57c8ede65dce5d966e37318cc6d23233f2a54373e7.
原文逐語: 「算した金額の合計額を控除した金額とする。一五十万円以下の部分に相」
Scope: ONLY the 一五十万以下 INCLUSIVE ceiling on the statutory amount (at most 500,000) in 地方税法 art. 733_18(5). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax733_18FiveHundredThousandInclusiveAlt

open JapanTaxLaw.TaxFinance

/-- 「一五十万以下」 — statutory threshold literal 500_000; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 500_000

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 500_000)

end JapanTaxLaw.LocalTax733_18FiveHundredThousandInclusiveAlt
