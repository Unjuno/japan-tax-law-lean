import JapanTaxLaw.TaxFinance

/-
# LocalTax169TwoMillionFiveHundredThousandInclusive — pinned clause 「禁刑若しくは二百五十万円以下の罰金に処し、又はこ」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 169, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|8b5845f132183041327186cd6d3105be287b6cfeb91b8e3eabbf77c6a5d12f21.
原文逐語: 「禁刑若しくは二百五十万円以下の罰金に処し、又はこ」
Scope: ONLY the 二百五十万円以下 (a fine of at most 2,500,000 yen for concealing property to evade 自動車税 collection) INCLUSIVE ceiling in 地方税法 art. 169(1). The 三年以下の拘禁刑, the 財産隠蔽手段 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax169TwoMillionFiveHundredThousandInclusive

open JapanTaxLaw.TaxFinance

/-- 「二百五十万以下」 — statutory threshold literal 2_500_000; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 2_500_000

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 2_500_000)

end JapanTaxLaw.LocalTax169TwoMillionFiveHundredThousandInclusive
