import JapanTaxLaw.TaxFinance

/-
# CertificateIssueDeadlineWithin15 — 証明書発給省令 第二条第四項（受理日から十五日以内に交付）

Pinned source:
  Law id: 420M60000400040
  Official title: 電解二酸化マンガンに対して課する不当廉売関税に関する政令第一条第一項第一号に規定する電気分解の工程を経て製造した二酸化マンガンでない旨の証明書の発給に関する省令
  Law type: Ministry of Finance Ordinance (省令)
  Revision: 420M60000400040_20240301_506M60000400008
  Raw snapshot: data/raw/420M60000400040_20240301_506M60000400008.law.json
  sha256: a1d170cfdd126cd2a584dfdc95fecaf6a1ba76d76977206d56232b6ae04f3bdb
  Statutory article: 第二条 (attr.Num = "2"), 第四項
  Source path: LawBody[2]/MainProvision/MainProvision[1]/Article:2/Article#2/
               Paragraph#4/ParagraphSentence/Sentence#1
  Normative unit id: NORM|b4e2b8e21314be77afac49475fad6065b8d4e9228cb3b42bddd2728be5b2dc5b

原文逐語（pinned, 一字一句改変なし, REFERENCE, verbatim-unique in whole law）:
  「第一項の規定による証明書の交付は、同項の申請を経済産業大臣が受理した日から十五日以内にするものとする。」

Variable contract:
  `acceptDay`, `deliverDay : Nat` are integer day counts on a common calendar
  (日, elapsed days from a caller-established epoch). `acceptDay` is the day
  METI (経済産業大臣) accepted the application; `deliverDay` is the day the
  certificate was issued. `deliverDay - acceptDay` saturates at 0 for
  `deliverDay < acceptDay`, and the explicit `acceptDay <= deliverDay` guard
  rejects such cases. The unit is days; the domain is Nat.

Scope: ONLY the 「受理日から十五日以内」 deadline (15 calendar days) in this
sentence is modelled. The identity of 第一項, the applying authority's other
powers, and calendar/month boundaries are NOT MODELLED (caller-established).

No `sorry`, `admit`, `axiom` or `Classical.choice`.
-/

namespace JapanTaxLaw.CertificateIssueDeadlineWithin15

/-- 十五日 = 15 (日, Nat). -/
def deadlineDays : Nat := 15

/-- 交付が受理日から十五日以内か。 -/
def withinDeadline (acceptDay deliverDay : Nat) : Bool :=
  decide (acceptDay <= deliverDay && deliverDay - acceptDay <= deadlineDays)

theorem at_day_15_true : withinDeadline 0 15 = true := by
  unfold withinDeadline deadlineDays
  decide

theorem at_day_16_false : withinDeadline 0 16 = false := by
  unfold withinDeadline deadlineDays
  decide

theorem before_acceptance_false : withinDeadline 5 4 = false := by
  unfold withinDeadline deadlineDays
  decide

end JapanTaxLaw.CertificateIssueDeadlineWithin15
