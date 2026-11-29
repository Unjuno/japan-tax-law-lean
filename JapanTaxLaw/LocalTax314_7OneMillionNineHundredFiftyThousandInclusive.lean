import JapanTaxLaw.TaxFinance

/-
# LocalTax314_7OneMillionNineHundredFiftyThousandInclusive — pinned clause 「いて「人的控除差調整額」という。）を控除した金額が零以上であるとき当該控除後の金額について、次の表の上欄に掲げる金額の区分に応じ、それぞれ同表の下欄に掲げる割合百九十五万円以下」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 314_7, paragraph 11.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|88a93c099a21e89094c2354b86e8382ce55988c53999d1cb8c16d20c7009ef99.
原文逐語: 「いて「人的控除差調整額」という。）を控除した金額が零以上であるとき当該控除後の金額について、次の表の上欄に掲げる金額の区分に応じ、それぞれ同表の下欄に掲げる割合百九十五万円以下」
Scope: ONLY the 百九十五万円以下 INCLUSIVE ceiling on the statutory amount (at most 1,950,000) in 地方税法 art. 314_7(11). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax314_7OneMillionNineHundredFiftyThousandInclusive

open JapanTaxLaw.TaxFinance

/-- 「百九十五万円以下」 — statutory threshold literal 1_950_000; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 1_950_000

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 1_950_000)

end JapanTaxLaw.LocalTax314_7OneMillionNineHundredFiftyThousandInclusive
