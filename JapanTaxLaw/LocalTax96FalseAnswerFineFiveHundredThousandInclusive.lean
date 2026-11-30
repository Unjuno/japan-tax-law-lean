import JapanTaxLaw.TaxFinance

/-
# LocalTax96FalseAnswerFineFiveHundredThousandInclusive — pinned clause 「五十万円以下の罰金に処する。一第九十四条第六項の場合において、国税徴収法第百四十一条の」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 96, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|d97a8aec88023cf3fb5b3737bf50dde0a41c84b0700445701595cd271d868b39.
原文逐語: 「五十万円以下の罰金に処する。一第九十四条第六項の場合において、国税徴収法第百四十一条の」
Scope: ONLY the 五十万以下 INCLUSIVE ceiling on the statutory fine (at most 500_000) in 地方税法 art. 96(1). The categorical 一年以下の拘禁刑 and the itemised offences are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax96FalseAnswerFineFiveHundredThousandInclusive

open JapanTaxLaw.TaxFinance

/-- 「五十万以下」 — statutory threshold literal 500_000; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 500_000

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 500_000)

end JapanTaxLaw.LocalTax96FalseAnswerFineFiveHundredThousandInclusive
