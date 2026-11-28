import JapanTaxLaw.TaxFinance

/-
# LocalTax34TwentyEightThousandStrict — pinned clause 「それぞれ次に定める金額の合計額（当該合計額が二万八千円を超える」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 34, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|0efe8383eea6b7ab6bd8c0afb98ea804a92f280210be21e88d7e9f52a2a88888.
原文逐語: 「それぞれ次に定める金額の合計額（当該合計額が二万八千円を超える」
Scope: ONLY the 二万八千円を超える STRICT ceiling on the summed 保険料 amounts (the total is capped at 28,000 yen) in 地方税法 art. 34(1), item 5. The 各区分 amounts, the 保険料 kind-ordering and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax34TwentyEightThousandStrict

open JapanTaxLaw.TaxFinance

/-- 「二万八千を超える」 — statutory threshold literal 28_000; STRICT boundary. -/
def inScope (amount : Nat) : Prop := 28_000 < amount

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (28_000 < amount)

end JapanTaxLaw.LocalTax34TwentyEightThousandStrict
