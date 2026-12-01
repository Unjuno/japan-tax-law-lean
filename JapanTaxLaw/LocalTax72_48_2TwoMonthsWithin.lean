import JapanTaxLaw.TaxFinance

/-
# LocalTax72_48_2TwoMonthsWithin — 地方税法 第七十二条の四十八の二 第二項
  「当該更正又は決定の請求は、それぞれ当該各号に掲げる日から二月以内にしなければならない。」

Pinned source:
  Law id: 325AC0000000226 (地方税法)
  Revision: 325AC0000000226_20261101_508AC0000000002
  Raw snapshot: data/raw/325AC0000000226_20261101_508AC0000000002.law.json
  sha256: 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53
  Statutory article: 第七十二条の四十八の二 (article Num = "72_48_2"; article title
  `第七十二条の四十八の二`; Paragraph#2 / ParagraphSentence / Sentence#2).
  Source path: LawBody[2]/MainProvision/MainProvision[1]/Article:72_48_2/Article#72_48_2/Paragraph#2/ParagraphSentence/Sentence#2.
  Normative unit: NORM|b58b55aa5dc20e745dc7e63ba584f441d8a7645016ebf037ec56d8c9294bd216
  (kind CONDITION; NOT_STARTED; dependency-free).

原文逐語（pinned, 一字一句改変なし）:
  「この場合において、当該更正又は決定の請求が次の各号のいずれかに該当するときは、当該更正又は決定の請求は、それぞれ当該各号に掲げる日から二月以内にしなければならない。」
  Modelled needle inside article + paragraph: 「二月以内」.

Semantic rule: the single kanji numeral 二 (= 2) is a GENUINE STANDALONE QUANTITY:
  二月 (two months) 以内. 「以内」 is INCLUSIVE (<=). NOT an ordinal cross-reference:
  it is not inside 第N項/号/条 nor 以下この項及び第N; NOT inside a kanji decimal run 「・」.
  NOT statutory literal 1. Raw surrounding context (no decimal truncation): 「…日から【二月以内】にしなければならない。」

Variable contract:
  `months : Nat` = 期間 (月), whole months. `threshold : Nat := 2` = 二月.
  `inScope months := months <= 2`; `inScopeBool months := decide (months <= 2)`.

Scope: ONLY 二月以内 INCLUSIVE. The other proviso cases, the 当該各号 dates, the
二以上 prefecture trigger in the caption, other articles are NOT MODELLED.
No `sorry`, `admit`, `axiom`, `Classical.choice`, or monotonicity typeclass.
-/

namespace JapanTaxLaw.LocalTax72_48_2TwoMonthsWithin

open JapanTaxLaw.TaxFinance

/-- 二月 = 2 months. -/
def threshold : Nat := 2

/-- 「…から二月以内にしなければならない」: months <= 2 (以内 = inclusive <=). -/
def inScope (months : Nat) : Prop :=
  months <= threshold

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (months : Nat) : Bool :=
  decide (months <= 2)

/-- inScopeBool true iff inScope (axiom-free). -/
theorem inScopeBool_iff (months : Nat) : inScopeBool months = true ↔ inScope months := by
  unfold inScopeBool inScope threshold
  simp

/-- Kernel-decided: 0 <= 2. -/
theorem zero_in : inScopeBool 0 = true := by decide
/-- Kernel-decided: 1 <= 2. -/
theorem one_in : inScopeBool 1 = true := by decide
/-- Kernel-decided boundary L-1 = 1. -/
theorem below_in : inScopeBool 1 = true := by decide
/-- Kernel-decided boundary at L = 2 (以内 inclusive). -/
theorem at_in : inScopeBool 2 = true := by decide
/-- Kernel-decided boundary L+1 = 3 outside. -/
theorem above_out : inScopeBool 3 = false := by decide

end JapanTaxLaw.LocalTax72_48_2TwoMonthsWithin
