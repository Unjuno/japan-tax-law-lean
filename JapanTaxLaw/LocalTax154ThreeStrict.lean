import JapanTaxLaw.TaxFinance

/-
# LocalTax154ThreeStrict — pinned clause 「総排気量が三リットルを超え」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 154, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|7ec1aa0267d001338028f316cfb437ee4e454a8381a4e121d7af9deaadc7fb17.
原文逐語: 「総排気量が三リットルを超え」
Scope: ONLY the 三リットルを超え STRICT ceiling on the statutory amount (at most 3) in 地方税法 art. 154(1). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax154ThreeStrict

open JapanTaxLaw.TaxFinance

/-- 「三リットルを超え」 — statutory threshold literal 3; STRICT boundary. -/
def inScope (amount : Nat) : Prop := 3 < amount

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (3 < amount)

end JapanTaxLaw.LocalTax154ThreeStrict
