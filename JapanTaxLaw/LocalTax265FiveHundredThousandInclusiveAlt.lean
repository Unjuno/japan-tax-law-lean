import JapanTaxLaw.TaxFinance

/-
# LocalTax265FiveHundredThousandInclusiveAlt — pinned clause 「は五十万円以下の罰金に処する。一前条の規定」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 265, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|e9f3473fcf039e8a11b60602cc102a344d5bdf30d6c5b22aa9c4a2765b6e609a.
原文逐語: 「は五十万円以下の罰金に処する。一前条の規定」
Scope: ONLY the 五十万以下 INCLUSIVE ceiling on the statutory amount (at most 500,000) in 地方税法 art. 265(1). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax265FiveHundredThousandInclusiveAlt

open JapanTaxLaw.TaxFinance

/-- 「五十万以下」 — statutory threshold literal 500_000; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 500_000

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 500_000)

end JapanTaxLaw.LocalTax265FiveHundredThousandInclusiveAlt
