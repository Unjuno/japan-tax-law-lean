import JapanTaxLaw.TaxFinance

/-
# LocalTax76GolfRateAbove1200Strict — 地方税法 第七十六条 第二項
  「千二百円を超える税率で課することができない。」

Pinned source:
  Law id: 325AC0000000226 (地方税法)
  Revision: 325AC0000000226_20261101_508AC0000000002
  Raw snapshot: data/raw/325AC0000000226_20261101_508AC0000000002.law.json
  sha256: 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53
  Statutory article: 第七十六条 (article Num = "76"; article title `第七十六条`;
  Paragraph#2 / ParagraphSentence / Sentence#1).
  Source path: LawBody[2]/MainProvision/MainProvision[1]/Article:76/Article#76/Paragraph#2/ParagraphSentence/Sentence#1.
  Normative unit: NORM|d034f705141ccc06c5a27bc6c3b79af9d17d53c3cc7ee23919bdf65528e05a66
  (kind CONDITION; NOT_STARTED; dependency-free).

原文逐語（pinned, 一字一句改変なし）:
  「道府県は、前項に定める標準税率を超える税率でゴルフ場利用税を課する場合には、千二百円を超える税率で課することができない。」
  Modelled needle inside article + paragraph: 「千二百円を超える」.

Semantic rule: the single kanji numeral 千二百 (= 1200) is a GENUINE STANDALONE QUANTITY:
  千二百円 (1200 yen) を超える. 「を超える」 is STRICT (>). NOT an ordinal cross-reference:
  it is not inside 第N項/号/条; NOT inside a kanji decimal run 「・」; NOT statutory literal 1.
  (Adjacent `百分の二` in the following proviso is UNMODELLED; no rate-ratio literal is added.)
  Raw surrounding context (no decimal truncation): 「…場合には、【千二百円を超える】税率で課することができない。」

Modelled predicate: the 場合 that CANNOT occur — a rate `> 1200`. We model the
numeric inequality `inScope rate := rate > 1200`. `inScopeBool` mirror.

Scope: ONLY 千二百円を超える STRICT. 標準税率, ゴルフ場利用税 rates, 百分の二
proviso, other paragraphs/articles NOT MODELLED. No `sorry`, `admit`, `axiom`,
`Classical.choice`, or monotonicity typeclass.
-/

namespace JapanTaxLaw.LocalTax76GolfRateAbove1200Strict

open JapanTaxLaw.TaxFinance

/-- 千二百円 = 1200. -/
def threshold : Nat := 1200

/-- 「千二百円を超える税率で課することができない」 numeric inequality: rate > 1200 (超え STRICT). -/
def inScope (rate : Nat) : Prop :=
  rate > threshold

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (rate : Nat) : Bool :=
  decide (rate > 1200)

/-- inScopeBool true iff inScope (axiom-free). -/
theorem inScopeBool_iff (rate : Nat) : inScopeBool rate = true ↔ inScope rate := by
  unfold inScopeBool inScope threshold
  simp

/-- Kernel-decided: 0 not > 1200. -/
theorem zero_out : inScopeBool 0 = false := by decide
/-- Kernel-decided boundary at L = 1200 not > 1200 (strict). -/
theorem at_out : inScopeBool 1200 = false := by decide
/-- Kernel-decided boundary L-1 = 1199 not > 1200. -/
theorem below_out : inScopeBool 1199 = false := by decide
/-- Kernel-decided boundary L+1 = 1201 > 1200. -/
theorem above_in : inScopeBool 1201 = true := by decide
/-- Kernel-decided: small positive not > 1200. -/
theorem one_out : inScopeBool 1 = false := by decide

end JapanTaxLaw.LocalTax76GolfRateAbove1200Strict
