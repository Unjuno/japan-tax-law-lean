import JapanTaxLaw.TaxFinance

/-
# LocalTax90AccumulatedTaxOver3MStrict — pinned clause 「同項各号に規定する申告、決定又は更正前の税額の計算の基礎とされていなかつたことについて当該特別徴収義務者の責めに帰すべき事由がないと認められるものがあるときは、その事実に基づく税額として政令で定めるところにより計算した金額を控除した税額）が三百万円を超えるときは、同項に規定する不」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 90, paragraph 4.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|1e00b0d21975455d69d5690deb0da2968f6f516c68ac56996084f133955d9286.
原文逐語: 「同項各号に規定する申告、決定又は更正前の税額の計算の基礎とされていなかつたことについて当該特別徴収義務者の責めに帰すべき事由がないと認められるものがあるときは、その事実に基づく税額として政令で定めるところにより計算した金額を控除した税額）が三百万円を超えるときは、同項に規定する不」
Scope: ONLY the 加算後累積納入税額が三百万円を超える (accumulated paid amount exceeding 3,000,000 yen) STRICT floor in 地方税法 art. 90(4) for the enhanced 不申告加算金額. The 政令 calculation, the 各号区分/割合 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax90AccumulatedTaxOver3MStrict

open JapanTaxLaw.TaxFinance

/-- 「三百万円を超える」 — statutory threshold literal 3_000_000; STRICT boundary. -/
def inScope (amount : Nat) : Prop := 3_000_000 < amount

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (3_000_000 < amount)

end JapanTaxLaw.LocalTax90AccumulatedTaxOver3MStrict
