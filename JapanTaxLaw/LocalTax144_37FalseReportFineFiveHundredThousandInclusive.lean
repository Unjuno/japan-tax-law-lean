import JapanTaxLaw.TaxFinance

/-
# LocalTax144_37FalseReportFineFiveHundredThousandInclusive — pinned clause 「一年以下の拘禁刑又は五十万円以下の罰金に処する。一第百四十四条の三十四第一項から第三項までの規定による届出をせず、又は偽つたとき。二第百四十四条の三十五第一項から第三項までの規定による報」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 144_37, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|99235dbd40e957bef32da503b5d4c73e76fd99263facfa235b0b5ea11cd01603.
原文逐語: 「一年以下の拘禁刑又は五十万円以下の罰金に処する。一第百四十四条の三十四第一項から第三項までの規定による届出をせず、又は偽つたとき。二第百四十四条の三十五第一項から第三項までの規定による報」
Scope: ONLY the 五十万以下 INCLUSIVE ceiling on the statutory fine (at most 500_000) in 地方税法 art. 144_37(1). The categorical 一年以下の拘禁刑 and the itemised offences are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax144_37FalseReportFineFiveHundredThousandInclusive

open JapanTaxLaw.TaxFinance

/-- 「五十万以下」 — statutory threshold literal 500_000; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 500_000

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 500_000)

end JapanTaxLaw.LocalTax144_37FalseReportFineFiveHundredThousandInclusive
