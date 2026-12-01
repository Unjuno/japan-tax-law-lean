import JapanTaxLaw.TaxFinance

/-
# LocalTax154SeatingAbove80Strict — 地方税法 第百五十四条 第一項 別表
  「乗車定員が八十人を超えるもの」

Pinned source:
  Law id: 325AC0000000226 (地方税法)
  Revision: 325AC0000000226_20261101_508AC0000000002
  Raw snapshot: data/raw/325AC0000000226_20261101_508AC0000000002.law.json
  sha256: 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53
  Statutory article: 第百五十四条 (article Num = "154"; article title `第百五十四条`;
  Paragraph#1 / TableStruct / Table / TableRow / TableColumn / Sentence#1).
  Source path: LawBody[2]/MainProvision/MainProvision[1]/Article:154/Article#154/Paragraph#1/TableStruct/Table/TableRow/TableColumn/Sentence#1.
  Normative unit: NORM|be5ebc7a4db16833e545fe2361ea0ea9af63e3067849e69820bc3adfce603b0b
  (kind CONDITION; NOT_STARTED; dependency-free).

原文逐語（pinned, 一字一句改変なし）:
  「（ｖｉｉ）\u3000乗車定員が八十人を超えるもの」
  Modelled needle inside article + paragraph + table cell: 「乗車定員が八十人を超えるもの」.

Semantic rule: the single kanji numeral 八十 (= 80) is a GENUINE STANDALONE QUANTITY:
  八十人 (80 persons) を超える. 「を超える」 is STRICT (>). NOT an ordinal cross-reference:
  not inside 第N項/号/条 (the （ｖｉｉ） label is not a kanji numeral; NOT `第七号`; not `以下この号`);
  NOT inside a kanji decimal run 「・」; NOT statutory literal 1. No adjacent decimal in this cell.
  Raw surrounding context (no decimal truncation): 「（ｖｉｉ）\u3000乗車定員が【八十人を超える】もの」.

Variable contract:
  `persons : Nat` = 乗車定員, whole persons. `threshold : Nat := 80` = 八十人.
  `inScope persons := persons > 80`; `inScopeBool persons := decide (persons > 80)`.

Scope: ONLY 八十人を超える STRICT for this table row. Other table rows
(one・five-litre decimals, 二・五/三・五/四・五 in 総排気量, other 乗車定員 tiers),
tax amounts, other articles NOT MODELLED. No `sorry`, `admit`, `axiom`,
`Classical.choice`, or monotonicity typeclass.
-/

namespace JapanTaxLaw.LocalTax154SeatingAbove80Strict

open JapanTaxLaw.TaxFinance

/-- 八十人 = 80 persons. -/
def threshold : Nat := 80

/-- 「乗車定員が八十人を超える」 numeric inequality: persons > 80 (超え STRICT). -/
def inScope (persons : Nat) : Prop :=
  persons > threshold

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (persons : Nat) : Bool :=
  decide (persons > 80)

/-- inScopeBool true iff inScope (axiom-free). -/
theorem inScopeBool_iff (persons : Nat) : inScopeBool persons = true ↔ inScope persons := by
  unfold inScopeBool inScope threshold
  simp

/-- Kernel-decided: 0 not > 80. -/
theorem zero_out : inScopeBool 0 = false := by decide
/-- Kernel-decided: small positive not > 80. -/
theorem one_out : inScopeBool 1 = false := by decide
/-- Kernel-decided boundary L-1 = 79. -/
theorem below_out : inScopeBool 79 = false := by decide
/-- Kernel-decided boundary at L = 80 not > 80 (strict). -/
theorem at_out : inScopeBool 80 = false := by decide
/-- Kernel-decided boundary L+1 = 81. -/
theorem above_in : inScopeBool 81 = true := by decide

end JapanTaxLaw.LocalTax154SeatingAbove80Strict
