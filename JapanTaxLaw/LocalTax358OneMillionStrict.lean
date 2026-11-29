import JapanTaxLaw.TaxFinance

/-
# LocalTax358OneMillionStrict — pinned clause 「百万円を超える額でその免れた税額に相当する」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 358, paragraph 2.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|dc4162e3b8833b1b3221ff8d4289604fd39d2bd842c7f58fa2fd90428cf68f0b.
原文逐語: 「百万円を超える額でその免れた税額に相当する」
Scope: ONLY the 百万円を超える STRICT threshold on the 免れた税額 (unpaid tax amount exceeding 1,000,000 yen) that raises the 罰金 ceiling in 地方税法 art. 358(2). The 情状判断, the 罰金の上限 computation and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax358OneMillionStrict

open JapanTaxLaw.TaxFinance

/-- 「百万を超える」 — statutory threshold literal 1_000_000; STRICT boundary. -/
def inScope (amount : Nat) : Prop := 1_000_000 < amount

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (1_000_000 < amount)

end JapanTaxLaw.LocalTax358OneMillionStrict
