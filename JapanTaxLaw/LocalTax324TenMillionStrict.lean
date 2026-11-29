import JapanTaxLaw.TaxFinance

/-
# LocalTax324TenMillionStrict — pinned clause 「は、同項の規定にかかわらず、千万円を超える額でそ」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 324, paragraph 2.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|dc0e015321e6bc0748669aa732e8733a1eade9d39ce6096ce557a7cf888690c4.
原文逐語: 「は、同項の規定にかかわらず、千万円を超える額でそ」
Scope: ONLY the 千万円を超える STRICT threshold on the 免れた税額 (unpaid tax amount exceeding 10,000,000 yen) that raises the 罰金 ceiling in 地方税法 art. 324(2). The 情状判断, the 罰金の上限 computation and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax324TenMillionStrict

open JapanTaxLaw.TaxFinance

/-- 「千万を超える」 — statutory threshold literal 10_000_000; STRICT boundary. -/
def inScope (amount : Nat) : Prop := 10_000_000 < amount

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (10_000_000 < amount)

end JapanTaxLaw.LocalTax324TenMillionStrict
