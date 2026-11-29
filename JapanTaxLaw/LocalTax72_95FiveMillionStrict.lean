import JapanTaxLaw.TaxFinance

/-
# LocalTax72_95FiveMillionStrict — pinned clause 「項の罰金の額は、同項の規定にかかわらず、五百万円を超える額でその免れた税額に」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 72_95, paragraph 5.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|ee1a561a0b8d8bcd8d152593ee32368fef2dc6048a27c3d7d18b891ef74f923f.
原文逐語: 「項の罰金の額は、同項の規定にかかわらず、五百万円を超える額でその免れた税額に」
Scope: ONLY the 五百万円を超える STRICT threshold on the 免れた税額 (unpaid tax amount exceeding 5,000,000 yen) that raises the 罰金 ceiling in 地方税法 art. 72_95(5). The 情状判断, the 罰金の上限 computation and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax72_95FiveMillionStrict

open JapanTaxLaw.TaxFinance

/-- 「五百万を超える」 — statutory threshold literal 5_000_000; STRICT boundary. -/
def inScope (amount : Nat) : Prop := 5_000_000 < amount

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (5_000_000 < amount)

end JapanTaxLaw.LocalTax72_95FiveMillionStrict
