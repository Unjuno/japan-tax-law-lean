import JapanTaxLaw.TaxFinance

/-
# LocalTax144_41FiveMillionStrict — pinned clause 「情状により、同項の罰金の額は、同項の規定にかかわらず、五百万円を超える」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 144_41, paragraph 6.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|778b1b94075c1b9084357eb24abf76dff53bb7e17d18fb885e00014de989b384.
原文逐語: 「情状により、同項の罰金の額は、同項の規定にかかわらず、五百万円を超える」
Scope: ONLY the 五百万円を超える STRICT threshold on the 罰金の額上限 (a fine ceiling exceeding 5,000,000 yen) in 地方税法 art. 144_41(6). The 免れた税額 computation, the 情状判断 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax144_41FiveMillionStrict

open JapanTaxLaw.TaxFinance

/-- 「五百万を超える」 — statutory threshold literal 5_000_000; STRICT boundary. -/
def inScope (amount : Nat) : Prop := 5_000_000 < amount

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (5_000_000 < amount)

end JapanTaxLaw.LocalTax144_41FiveMillionStrict
