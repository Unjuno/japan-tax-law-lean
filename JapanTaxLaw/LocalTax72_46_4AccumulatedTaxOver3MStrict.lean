import JapanTaxLaw.TaxFinance

/-
# LocalTax72_46_4AccumulatedTaxOver3MStrict — pinned clause 「税額）が三百万円を超えるときは、同項に規定する不申告加算金額は」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 72_46, paragraph 4.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|c610a7b0a52b690a4fb1064ade5579e2dbc94dea72c984e5ee78d66b51771241.
原文逐語: 「税額）が三百万円を超えるときは、同項に規定する不申告加算金額は」
Scope: ONLY the 加算後累積納付税額が三百万円を超える (accumulated paid tax amount exceeding 3,000,000 yen) STRICT floor in 地方税法 art. 72_46(4) for the enhanced 不申告加算金額. The 政令 calculation, the 各号区分/割合 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax72_46_4AccumulatedTaxOver3MStrict

open JapanTaxLaw.TaxFinance

/-- 「三百万円を超える」 — statutory threshold literal 3_000_000; STRICT boundary. -/
def inScope (amount : Nat) : Prop := 3_000_000 < amount

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (3_000_000 < amount)

end JapanTaxLaw.LocalTax72_46_4AccumulatedTaxOver3MStrict
