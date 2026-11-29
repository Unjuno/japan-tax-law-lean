import JapanTaxLaw.TaxFinance

/-
# LocalTax72_49_3FiveMillionStrict — pinned clause 「額が五百万円を超える場合には、情状により、同項の罰金の額は、同項の規定にかかわらず、」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 72_49_3, paragraph 4.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|1ff6e8c8fe23aa2d3feedc2e49580b72a55f312206d26e2dfe104ec4432f6a3e.
原文逐語: 「額が五百万円を超える場合には、情状により、同項の罰金の額は、同項の規定にかかわらず、」
Scope: ONLY the 五百万円を超える STRICT threshold on the 免れた税額 (unpaid tax amount exceeding 5_000_000 yen) in 地方税法 art. 72_49_3(4). The other literals, the 構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax72_49_3FiveMillionStrict

open JapanTaxLaw.TaxFinance

/-- 「五百万円を超える」 — statutory threshold literal 5_000_000; STRICT boundary. -/
def inScope (amount : Nat) : Prop := 5_000_000 < amount

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (5_000_000 < amount)

end JapanTaxLaw.LocalTax72_49_3FiveMillionStrict
