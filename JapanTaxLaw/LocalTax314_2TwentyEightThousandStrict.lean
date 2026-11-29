import JapanTaxLaw.TaxFinance

/-
# LocalTax314_2TwentyEightThousandStrict — pinned clause 「当該合計額が二万八千円を超える場合に」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 314_2, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|fd0cfc901ce3eaf3085347e59d6539a37dcb37aa7f185d99fa7bff5e98cebbeb.
原文逐語: 「当該合計額が二万八千円を超える場合に」
Scope: ONLY the 二万八千円を超える STRICT ceiling on the 保険料の合計額 (total premium amount exceeding 28,000 yen) in 地方税法 art. 314_2(1). The 保険料区分 ごとの控除額, the 所得控除計算 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax314_2TwentyEightThousandStrict

open JapanTaxLaw.TaxFinance

/-- 「二万八千を超える」 — statutory threshold literal 28_000; STRICT boundary. -/
def inScope (total : Nat) : Prop := 28_000 < total

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (total : Nat) : Bool := decide (28_000 < total)

end JapanTaxLaw.LocalTax314_2TwentyEightThousandStrict
