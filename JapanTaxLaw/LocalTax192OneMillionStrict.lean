import JapanTaxLaw.TaxFinance

/-
# LocalTax192OneMillionStrict — pinned clause 「百万円を超える場合には、情状により」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 192, paragraph 2.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|f8c21bd1525aed20369ab5d6a7441a6cc402a26259c82f56c085e6374426c606.
原文逐語: 「百万円を超える場合には、情状により」
Scope: ONLY the 百万円を超える STRICT threshold on the 免れた税額 (unpaid tax amount exceeding 1,000,000 yen) in 地方税法 art. 192(2). The 罰金の額 computation, the 情状判断 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax192OneMillionStrict

open JapanTaxLaw.TaxFinance

/-- 「百万を超える」 — statutory threshold literal 1_000_000; STRICT boundary. -/
def inScope (amount : Nat) : Prop := 1_000_000 < amount

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (1_000_000 < amount)

end JapanTaxLaw.LocalTax192OneMillionStrict
