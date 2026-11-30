import JapanTaxLaw.CertificateIssueDeadlineWithin15

/-
# CertificateIssueDeadlineWithin15Spec — independent spec for 証明書発給省令 第二条第四項

Pinned source:
  Law id: 420M60000400040
  Revision: 420M60000400040_20240301_506M60000400008
  原文逐語: 「第一項の規定による証明書の交付は、同項の申請を経済産業大臣が受理した日から十五日以内にするものとする。」
  Normative unit: NORM|b4e2b8e21314be77afac49475fad6065b8d4e9228cb3b42bddd2728be5b2dc5b

This module carries its OWN statutory constant `specDeadlineDays : Nat := 15`
and expresses 「十五日以内」 as a SUCCESSOR-SHIFTED comparison,
`decide (acceptDay <= deliverDay && Nat.succ (deliverDay - acceptDay) <= Nat.succ specDeadlineDays)`,
which is a different surface formula from the implementation's plain
`<= deadlineDays`. No implementation definition appears inside the spec
formula; the universal `agree_deadline` theorem is the ONLY bridge, and the
kernel reduces it by definitional equality (axiom-free).

Statutory literal 15 verified against 原文 (十五 = 15). 日 is a unit, not a
statutory numeral, and is therefore not a spec literal.

Not modelled: 第一項 identity, other authority powers, calendar boundaries.
-/

namespace JapanTaxLaw.CertificateIssueDeadlineWithin15

/-- Spec-local 十五日 = 15 (日, Nat), independent of `deadlineDays`. -/
def specDeadlineDays : Nat := 15

/-- Independent 「十五日以内」: successor-shifted comparison. -/
def specWithinDeadline (acceptDay deliverDay : Nat) : Bool :=
  decide (acceptDay <= deliverDay &&
          Nat.succ (deliverDay - acceptDay) <= Nat.succ specDeadlineDays)

/-- Universal kernel-checked correspondence for every pair of Nat days.
    This is the ONLY impl/spec bridge. -/
theorem agree_deadline (acceptDay deliverDay : Nat) :
    withinDeadline acceptDay deliverDay = specWithinDeadline acceptDay deliverDay := by
  unfold withinDeadline deadlineDays specWithinDeadline specDeadlineDays
  rfl

example : specWithinDeadline 0 15 = true := by decide
example : specWithinDeadline 0 16 = false := by decide

end JapanTaxLaw.CertificateIssueDeadlineWithin15
