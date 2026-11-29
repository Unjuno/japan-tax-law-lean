import JapanTaxLaw.TaxFinance

/-
# LocalTax163OneMillionStrict — pinned clause 「免れた税額が百万円を超える場合には、情状により、同項の罰金の額は、同項の規」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 163, paragraph 2.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|02fe7e221459183a95bcd4433886986740cc4ad813c7363dcf0d2c8fdcec3f7d.
原文逐語: 「免れた税額が百万円を超える場合には、情状により、同項の罰金の額は、同項の規」
Scope: ONLY the 百万を超える STRICT ceiling on the statutory amount (at most 1,000,000) in 地方税法 art. 163(2). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax163OneMillionStrict

open JapanTaxLaw.TaxFinance

/-- 「百万を超える」 — statutory threshold literal 1_000_000; STRICT boundary. -/
def inScope (amount : Nat) : Prop := 1_000_000 < amount

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (1_000_000 < amount)

end JapanTaxLaw.LocalTax163OneMillionStrict
