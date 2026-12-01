import JapanTaxLaw.TaxFinance

/-!
# LocalTaxArt20_3CompensationWithinThirtyDays — 地方税法 art.20の3(3)（三十日以内の補償）

Pinned source:
  Law id: 325AC0000000226
  Revision: 325AC0000000226_20261101_508AC0000000002
  Snapshot: data/raw/325AC0000000226_20261101_508AC0000000002.law.json
  SHA-256: 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53
  Source path: LawBody[2]/MainProvision/MainProvision[0]/Article:20_3/Article#20_3/Paragraph#3/ParagraphSentence/Sentence#1

Normative unit: NORM|a00cd1c414ad247a32874915eccbdc5aaf616c7fb4eb3c4971692345ba225d54
原文逐語: 「前項の補償は、市町村の請求があつた日から、遅くとも、三十日以内にしなければならない。」

Computation: `deadlineDays : Nat := 30`; `withinDeadline days := days <= deadlineDays`.
「以内」 is INCLUSIVE: the boundary 30 itself is true, 31 is false. `days` is a
caller-established count of elapsed days since the municipality's request (unit: days).

Scope: ONLY the inclusive ≤30-day deadline comparison. The existence and content
of the compensation (前項), determination of the request date, the identity of the
municipality, the payment procedure and every other rule of art.20の3 are
NOT MODELLED. One bounded computable slice, not an article- or law-level
completion claim. No legal conclusion is provided: LEGAL_REVIEW_PENDING.
No `sorry`, `admit`, `axiom`, no `Classical.choice`.
-/
namespace JapanTaxLaw.LocalTaxArt20_3CompensationWithinThirtyDays

open JapanTaxLaw.TaxFinance

/-- art.20の3(3): 「三十日」. Unit: days; domain: Nat. -/
def deadlineDays : Nat := 30

/-- Inclusive test: 三十日以内 (true at exactly 30). -/
def withinDeadline (days : Nat) : Bool :=
  days <= deadlineDays

example : deadlineDays = 30 := by decide
example : withinDeadline 0 = true := by decide
example : withinDeadline 29 = true := by decide
example : withinDeadline 30 = true := by decide
example : withinDeadline 31 = false := by decide

end JapanTaxLaw.LocalTaxArt20_3CompensationWithinThirtyDays
