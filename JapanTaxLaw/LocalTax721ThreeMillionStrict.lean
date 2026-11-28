import JapanTaxLaw.TaxFinance

/-
# LocalTax721ThreeMillionStrict — pinned clause 「三百万円を超えるときは、同項に規定す」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 721, paragraph 4.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|f8cdf738a240adcc0a670695211c9f4593aa86e3dc6c32a5500a5076cf802a95.
原文逐語: 「三百万円を超えるときは、同項に規定す」
Scope: ONLY the 三百万円を超える STRICT ceiling on the 加算後累積納入税額 (unreported additional tax total for a 特別徴収義務者 exceeding 3,000,000 yen) in 地方税法 art. 721(4). The 不申告加算金額 computation, the 各号区分 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax721ThreeMillionStrict

open JapanTaxLaw.TaxFinance

/-- 「三百万を超える」 — statutory threshold literal 3_000_000; STRICT boundary. -/
def inScope (amount : Nat) : Prop := 3_000_000 < amount

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (3_000_000 < amount)

end JapanTaxLaw.LocalTax721ThreeMillionStrict
