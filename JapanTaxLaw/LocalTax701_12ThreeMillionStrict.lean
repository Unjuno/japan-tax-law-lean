import JapanTaxLaw.TaxFinance

/-
# LocalTax701_12ThreeMillionStrict — pinned clause 「るものがあるときは、その事実に基づく税額として政令で定めるところにより計算した金額を控除した税額）が三百万円を超えるときは、同項に規定する不申告」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 701_12, paragraph 4.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|583a6f7f99e43ec9cc6f9f6c37560b75abcf334713e1e01ba1bb54249981e858.
原文逐語: 「るものがあるときは、その事実に基づく税額として政令で定めるところにより計算した金額を控除した税額）が三百万円を超えるときは、同項に規定する不申告」
Scope: ONLY the 三百万円を超える STRICT threshold on the adjusted 加算後総額税款 (amount exceeding 3,000,000 yen) that changes the 不申告加算金額 in 地方税法 art. 701_12(4). The 政令で定める computation, the 各号割合 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax701_12ThreeMillionStrict

open JapanTaxLaw.TaxFinance

/-- 「三百万を超える」 — statutory threshold literal 3_000_000; STRICT boundary. -/
def inScope (amount : Nat) : Prop := 3_000_000 < amount

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (3_000_000 < amount)

end JapanTaxLaw.LocalTax701_12ThreeMillionStrict
