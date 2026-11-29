import JapanTaxLaw.TaxFinance

/-
# LocalTax71_35FiveHundredThousandInclusive — pinned clause 「乗じて計算した金額の合計額から累積納入税額を当該各号に掲げる金額に区分してそれぞれの金額に当該各号に定める割合を乗じて計算した金額の合計額を控除した金額とする。一五十万円以下の部分に相」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 71_35, paragraph 5.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|a0a89c1d0942359bc603c15636c107810316c1aaeb8d7d7f814c40af54fe5e0f.
原文逐語: 「乗じて計算した金額の合計額から累積納入税額を当該各号に掲げる金額に区分してそれぞれの金額に当該各号に定める割合を乗じて計算した金額の合計額を控除した金額とする。一五十万円以下の部分に相」
Scope: ONLY the 一五十万以下 INCLUSIVE ceiling on the statutory amount (at most 500,000) in 地方税法 art. 71_35(5). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax71_35FiveHundredThousandInclusive

open JapanTaxLaw.TaxFinance

/-- 「一五十万以下」 — statutory threshold literal 500_000; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 500_000

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 500_000)

end JapanTaxLaw.LocalTax71_35FiveHundredThousandInclusive
