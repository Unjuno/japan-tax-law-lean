import JapanTaxLaw.TaxFinance

/-
# LocalTax701_61ThreeMillionStrict — pinned clause 「ころにより計算した金額を控除した税額）が三百万円を超えるときは、同項に規定す」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 701_61, paragraph 4.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|63a780070e729e4221e7aba77ffd0c2edf4ded0280d4e318c73ca86b3712af72.
原文逐語: 「ころにより計算した金額を控除した税額）が三百万円を超えるときは、同項に規定す」
Scope: ONLY the 三百万円を超える STRICT threshold on the adjusted 税額 (amount exceeding 3,000,000 yen) that changes the 不申告加算金額 in 地方税法 art. 701_61(4). The 政令で定める computation, the 各号割合 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax701_61ThreeMillionStrict

open JapanTaxLaw.TaxFinance

/-- 「三百万を超える」 — statutory threshold literal 3_000_000; STRICT boundary. -/
def inScope (amount : Nat) : Prop := 3_000_000 < amount

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (3_000_000 < amount)

end JapanTaxLaw.LocalTax701_61ThreeMillionStrict
