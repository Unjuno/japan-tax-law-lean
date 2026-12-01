import JapanTaxLaw.TaxFinance

/-
# LocalTax59AppealWithin30Days — 地方税法 第五十九条 第六項
  「その決定の通知を受けた日から三十日以内に裁判所に出訴することができる。」

Pinned source:
  Law id: 325AC0000000226 (地方税法)
  Revision: 325AC0000000226_20261101_508AC0000000002
  Raw snapshot: data/raw/325AC0000000226_20261101_508AC0000000002.law.json
  sha256: 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53
  Statutory article: 第五十九条 (article Num = "59"; article title `第五十九条`;
  Paragraph#6 / ParagraphSentence / Sentence#1).
  Source path: LawBody[2]/MainProvision/MainProvision[1]/Article:59/Article#59/Paragraph#6/ParagraphSentence/Sentence#1.
  Normative unit: NORM|7387acc61b2d235130658d9a10c7f829386ce1844989ff97b9faf099c2f3e00c
  (kind REFERENCE; NOT_STARTED; dependency-free).

原文逐語（pinned, 一字一句改変なし）:
  「第二項の規定による総務大臣の決定について違法があると認める道府県知事は、その決定の通知を受けた日から三十日以内に裁判所に出訴することができる。」
  Modelled needle inside article + paragraph: 「三十日以内」.

Semantic rule: the single kanji numeral 三十 (= 30) is a GENUINE STANDALONE QUANTITY:
  三十日 (thirty days) 以内. 「以内」 is INCLUSIVE (<=). NOT an ordinal cross-reference:
  it is not inside 第N項/号/条 (the 第二項 in the sentence has numeral 二 which is NOT modelled);
  NOT inside a kanji decimal run 「・」; NOT statutory literal 1.
  Raw surrounding context (no decimal truncation): 「…通知を受けた日から【三十日以内】に裁判所に出訴することができる。」

Variable contract:
  `days : Nat` = 期間 (日), whole days. `threshold : Nat := 30` = 三十日.
  `inScope days := days <= 30`; `inScopeBool days := decide (days <= 30)`.

Scope: ONLY 三十日以内 INCLUSIVE for 出訴. The 第二項 reference, 違法 finding,
出訴 procedure, other articles are NOT MODELLED. No `sorry`, `admit`, `axiom`,
`Classical.choice`, or monotonicity typeclass.
-/

namespace JapanTaxLaw.LocalTax59AppealWithin30Days

open JapanTaxLaw.TaxFinance

/-- 三十日 = 30 days. -/
def threshold : Nat := 30

/-- 「…通知を受けた日から三十日以内に裁判所に出訴することができる」: days <= 30. -/
def inScope (days : Nat) : Prop :=
  days <= threshold

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (days : Nat) : Bool :=
  decide (days <= 30)

/-- inScopeBool true iff inScope (axiom-free). -/
theorem inScopeBool_iff (days : Nat) : inScopeBool days = true ↔ inScope days := by
  unfold inScopeBool inScope threshold
  simp

/-- Kernel-decided: 0 <= 30. -/
theorem zero_in : inScopeBool 0 = true := by decide
/-- Kernel-decided: 1 <= 30. -/
theorem one_in : inScopeBool 1 = true := by decide
/-- Kernel-decided boundary L-1 = 29. -/
theorem below_in : inScopeBool 29 = true := by decide
/-- Kernel-decided boundary at L = 30 (以内 inclusive). -/
theorem at_in : inScopeBool 30 = true := by decide
/-- Kernel-decided boundary L+1 = 31 outside. -/
theorem above_out : inScopeBool 31 = false := by decide

end JapanTaxLaw.LocalTax59AppealWithin30Days
