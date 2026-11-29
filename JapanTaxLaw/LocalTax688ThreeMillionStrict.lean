import JapanTaxLaw.TaxFinance

/-
# LocalTax688ThreeMillionStrict — pinned clause 「て政令で定めるところにより計算した金額を控除した税額）が三百万円を超えるときは」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 688, paragraph 4.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|6d0dd28c85a52ff62787ddf36660afc577cedf379946dc4bcfd20ed947861f80.
原文逐語: 「て政令で定めるところにより計算した金額を控除した税額）が三百万円を超えるときは」
Scope: ONLY the 三百万円を超える STRICT threshold on the 控除後税額 (adjusted tax amount exceeding 3,000,000 yen) in 地方税法 art. 688(4). The 不申告加算金額 算定, the 責めに帰すべき事由判断 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax688ThreeMillionStrict

open JapanTaxLaw.TaxFinance

/-- 「三百万を超える」 — statutory threshold literal 3_000_000; STRICT boundary. -/
def inScope (amount : Nat) : Prop := 3_000_000 < amount

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (3_000_000 < amount)

end JapanTaxLaw.LocalTax688ThreeMillionStrict
