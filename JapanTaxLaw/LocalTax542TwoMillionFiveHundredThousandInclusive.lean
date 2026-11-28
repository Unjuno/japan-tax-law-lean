import JapanTaxLaw.TaxFinance

/-
# LocalTax542TwoMillionFiveHundredThousandInclusive — pinned clause 「以下の拘禁刑若しくは二百五十万円以下」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 542, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|9659f1b98f4bb539c17f6fb906129b954d892aaacd76e67716929753c0bf31a1.
原文逐語: 「以下の拘禁刑若しくは二百五十万円以下」
Scope: ONLY the 二百五十万円以下 (a fine of at most 2,500,000 yen for concealing property to evade 鉱産税 collection) INCLUSIVE ceiling in 地方税法 art. 542(1). The 財産隠蔽手段, the 拘禁刑 term and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax542TwoMillionFiveHundredThousandInclusive

open JapanTaxLaw.TaxFinance

/-- 「二百五十万以下」 — statutory threshold literal 2_500_000; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 2_500_000

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 2_500_000)

end JapanTaxLaw.LocalTax542TwoMillionFiveHundredThousandInclusive
