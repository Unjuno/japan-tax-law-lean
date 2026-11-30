import JapanTaxLaw.TaxFinance

/-
# LocalTax74_18FalseReportFineFiveHundredThousandInclusive — pinned clause 「五十万円以下の罰金に処する。一第七十四条の十六の規定による報告をせず、又は偽つたとき。二前条の規定に違反して、帳簿を備えず、若しくは帳簿の記載をせず、若しくは偽り、又」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 74_18, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|9736fb021b6f69a7a0e1eace64f056f43de4a74e6cf7b4dca9e4b9bb24839001.
原文逐語: 「五十万円以下の罰金に処する。一第七十四条の十六の規定による報告をせず、又は偽つたとき。二前条の規定に違反して、帳簿を備えず、若しくは帳簿の記載をせず、若しくは偽り、又」
Scope: ONLY the 五十万以下 INCLUSIVE ceiling on the statutory fine (at most 500_000) in 地方税法 art. 74_18(1). The categorical 一年以下の拘禁刑 and the itemised offences are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax74_18FalseReportFineFiveHundredThousandInclusive

open JapanTaxLaw.TaxFinance

/-- 「五十万以下」 — statutory threshold literal 500_000; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 500_000

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 500_000)

end JapanTaxLaw.LocalTax74_18FalseReportFineFiveHundredThousandInclusive
