import JapanTaxLaw.TaxFinance

/-
# LocalTax144_47ThreeMillionYenStrict — pinned clause 「その事実に基づく税額として政令で定めるところにより計算した金額を控除した税額）が三百万円を超える」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 144_47, paragraph 4.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|7768e01b92cea4fe17ca74c8d788f5e89e2abf9fbaa34fb31aee6f47b28880d5.
原文逐語: 「その事実に基づく税額として政令で定めるところにより計算した金額を控除した税額）が三百万円を超える」
Scope: ONLY the 加算後累積納付税額が三百万円を超える (net accumulated tax exceeding 3,000,000 yen) STRICT floor in 地方税法 art. 144_47(4) for the enhanced 不申告加算金額. The 政令 calculation, the 各号区分/割合 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax144_47ThreeMillionYenStrict

open JapanTaxLaw.TaxFinance

/-- 「三百万を超える」 — statutory threshold literal 3_000_000; STRICT boundary. -/
def inScope (amount : Nat) : Prop := 3_000_000 < amount

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (3_000_000 < amount)

end JapanTaxLaw.LocalTax144_47ThreeMillionYenStrict
