import JapanTaxLaw.TaxFinance

/-
# LocalTax526FiveHundredThousandInclusive — pinned clause 「違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。一前条の規定によ」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 526, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|cfa0014e73f27c1e0443ec2657ad821973f89b881aa3d000dbeb8f3796155c11.
原文逐語: 「違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。一前条の規定によ」
Scope: ONLY the 五十万以下 INCLUSIVE ceiling on the statutory amount (at most 500_000) in 地方税法 art. 526(1). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax526FiveHundredThousandInclusive

open JapanTaxLaw.TaxFinance

/-- 「五十万以下」 — statutory threshold literal 500_000; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 500_000

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 500_000)

end JapanTaxLaw.LocalTax526FiveHundredThousandInclusive
