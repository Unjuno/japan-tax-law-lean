import JapanTaxLaw.TaxFinance

/-
# LocalTax536RebatePartialFiveHundredThousandInclusive — pinned clause 「割合を乗じて計算した金額の合計額を控除した金額とする。一五十万円以下」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 536, paragraph 4.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|7bbe5b6b306244dfd23fae00bf99a7d093f7f1494af5107f6f38cb6ae11b4a5b.
原文逐語: 「割合を乗じて計算した金額の合計額を控除した金額とする。一五十万円以下」
Scope: ONLY the 五十万以下 INCLUSIVE ceiling on the statutory partial amount (at most 500_000) in 地方税法 art. 536(4). Other context is NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax536RebatePartialFiveHundredThousandInclusive

open JapanTaxLaw.TaxFinance

/-- 「五十万以下」 — statutory threshold literal 500_000; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 500_000

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 500_000)

end JapanTaxLaw.LocalTax536RebatePartialFiveHundredThousandInclusive
