import JapanTaxLaw.TaxFinance

/-
# LocalTax71_55ThreeMillionStrict — pinned clause 「ないと認められるものがあるときは、その事実に基づく税額として政令で定めるところにより計算した金額を控除した税額）が三百万円を超える」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 71_55, paragraph 5.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|5acd83a8fc6f29f0676bfbf6e868356b1656978cf434f4973019dfea2b08efab.
原文逐語: 「ないと認められるものがあるときは、その事実に基づく税額として政令で定めるところにより計算した金額を控除した税額）が三百万円を超える」
Scope: ONLY the 三百万円を超える STRICT threshold on the 加算後累積納入税額 (the late-payment levy base exceeding 3_000_000 yen) in 地方税法 art. 71_55(5). The other literals, the 構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax71_55ThreeMillionStrict

open JapanTaxLaw.TaxFinance

/-- 「三百万円を超える」 — statutory threshold literal 3_000_000; STRICT boundary. -/
def inScope (amount : Nat) : Prop := 3_000_000 < amount

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (3_000_000 < amount)

end JapanTaxLaw.LocalTax71_55ThreeMillionStrict
