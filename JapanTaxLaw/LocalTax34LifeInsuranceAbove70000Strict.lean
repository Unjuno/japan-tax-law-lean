import JapanTaxLaw.TaxFinance

/-
# LocalTax34LifeInsuranceAbove70000Strict — 地方税法 第三十四条 第一項 第五号
  「当該合計額が七万円を超える場合には、七万円」

Pinned source:
  Law id: 325AC0000000226 (地方税法)
  Revision: 325AC0000000226_20261101_508AC0000000002
  Raw snapshot: data/raw/325AC0000000226_20261101_508AC0000000002.law.json
  sha256: 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53
  Statutory article: 第三十四条 (article Num = "34"; article title `第三十四条`;
  Paragraph#1 / Item#5 / ItemSentence / Column#2 / Sentence#1).
  Source path: LawBody[2]/MainProvision/MainProvision[1]/Article:34/Article#34/Paragraph#1/Item#5/ItemSentence/Column#2/Sentence#1.
  Normative unit: NORM|2a73e6bb00d0e2b23fab5f5ee6030ab920ce010289b3f68888b4508775328970
  (kind CONDITION; NOT_STARTED; dependency-free).

原文逐語（pinned, 一字一句改変なし）:
  「次のイからハまでに掲げる場合の区分に応じ、それぞれイからハまでに定める金額の合計額（当該合計額が七万円を超える場合には、七万円）」
  Modelled needle inside article + paragraph + item: 「七万円を超える」.

Semantic rule: the single kanji numeral 七万 (= 70,000) is a GENUINE STANDALONE QUANTITY:
  七万円 (¥70,000) を超える. 「を超える」 is STRICT (>). NOT an ordinal cross-reference:
  not inside 第N項/号/条; not `以下この項及び第N`; NOT inside a kanji decimal run 「・」; NOT literal 1.
  The second 七万 in 「…場合には、七万円」 (the capped amount) is UNMODELLED; the modelled numeral is the
  standalone `七万` in 「七万円を超える」. NOTE: the adjacent subitems `イ`/`ロ`/`ハ`, 一万二千/三万二千/
  五万六千/四万/七万/二万八千 inside those subitems are NOT part of this unit; no extra numeral is modelled.
  Raw surrounding context (no decimal truncation): 「…金額の合計額（当該合計額が【七万円を超える】場合には、七万円）」.

Variable contract:
  `yen : Nat` = 当該合計額 (¥), whole yen. `threshold : Nat := 70000` = 七万円.
  `inScope yen := yen > 70000`; `inScopeBool yen := decide (yen > 70000)`.

Scope: ONLY 七万円を超える STRICT. イ/ロ/ハ rates, 二万八千/七万 caps, other items/
articles NOT MODELLED. No `sorry`, `admit`, `axiom`, `Classical.choice`, or typeclass.
-/

namespace JapanTaxLaw.LocalTax34LifeInsuranceAbove70000Strict

open JapanTaxLaw.TaxFinance

/-- 七万円 = ¥70,000. -/
def threshold : Nat := 70000

/-- 「当該合計額が七万円を超える」 numeric inequality: yen > 70,000 (超え STRICT). -/
def inScope (yen : Nat) : Prop :=
  yen > threshold

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (yen : Nat) : Bool :=
  decide (yen > 70000)

/-- inScopeBool true iff inScope (axiom-free). -/
theorem inScopeBool_iff (yen : Nat) : inScopeBool yen = true ↔ inScope yen := by
  unfold inScopeBool inScope threshold
  simp

/-- Kernel-decided: 0 not > 70000. -/
theorem zero_out : inScopeBool 0 = false := by decide
/-- Kernel-decided: small positive not > 70000. -/
theorem one_out : inScopeBool 1 = false := by decide
/-- Kernel-decided boundary L-1 = 69999. -/
theorem below_out : inScopeBool 69999 = false := by decide
/-- Kernel-decided boundary at L = 70000 not > 70000 (strict). -/
theorem at_out : inScopeBool 70000 = false := by decide
/-- Kernel-decided boundary L+1 = 70001. -/
theorem above_in : inScopeBool 70001 = true := by decide

end JapanTaxLaw.LocalTax34LifeInsuranceAbove70000Strict
