import JapanTaxLaw.TaxFinance

/-
# LocalTax328_11ThreeMillionStrict — pinned clause 「て政令で定めるところにより計算した金額を控除した税額）が三百万円を超えるときは、同項に規定する不申告加算金額は、」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 328_11, paragraph 4.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|257a0dfa3cd0f976a1d601daf618627a1024b52075ba3493ae1b3096da6841fb.
原文逐語: 「て政令で定めるところにより計算した金額を控除した税額）が三百万円を超えるときは、同項に規定する不申告加算金額は、」
Scope: ONLY the 三百万円を超える STRICT ceiling on the 加算後累積納入税額 (unreported additional tax total for a 特別徴収義務者 exceeding 3,000,000 yen) in 地方税法 art. 328_11(4). The 不申告加算金額 computation, the 各号区分 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax328_11ThreeMillionStrict

open JapanTaxLaw.TaxFinance

/-- 「三百万を超える」 — statutory threshold literal 3_000_000; STRICT boundary. -/
def inScope (amount : Nat) : Prop := 3_000_000 < amount

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (3_000_000 < amount)

end JapanTaxLaw.LocalTax328_11ThreeMillionStrict
