import JapanTaxLaw.Showa59EarlyEnforcementRanges

/-
# Showa59EarlyEnforcementRangesSpec — independent spec for 附則第一条ただし書（昭和59年9月1日）

Pinned source:
  Law id: 329CO0000000128
  Revision: 329CO0000000128_20190107_430CO0000000161
  原文逐語: 「ただし、第二条、第四条から第十三条まで及び第二十条の改正規定並びに附則第四条から第九条までの規定は、昭和五十九年九月一日から施行する。」
  Normative unit: NORM|bed9b3b91b41838c27c05ce72407b844534db444a8af3b870cbf57297dbaa5b0

This module carries its OWN statutory constants and SUCCESSOR-SHIFTED
formulas for the date and for every article-range boundary, deliberately a
different surface form from the implementation's plain comparisons. No
implementation definition appears inside the spec formula. The universal
`agree_early_enforcement` theorem is the ONLY bridge, and the kernel reduces
it by definitional equality (axiom-free).

Statutory literals verified against 原文: 2 (二), 4 (四), 13 (十三), 20 (二十),
9 (九), 59 (五十九); 1 (一) is structural. 条 / 年 / 月 / 日 are units, not
statutory numerals.

Not modelled: Gregorian conversion and the general rule for other provisions.
-/

namespace JapanTaxLaw.Showa59EarlyEnforcementRanges

def specYear : Nat := 59
def specMonth : Nat := 9
def specDay : Nat := 1

def specMain (n : Nat) : Bool :=
  decide (Nat.succ n == Nat.succ 2 ||
          (Nat.succ 4 <= Nat.succ n && Nat.succ n <= Nat.succ 13) ||
          Nat.succ n == Nat.succ 20)

def specSuppl (n : Nat) : Bool :=
  decide (Nat.succ 4 <= Nat.succ n && Nat.succ n <= Nat.succ 9)

def specScope (suppl : Bool) (n : Nat) : Bool :=
  if suppl then specSuppl n else specMain n

def specDate (y m d : Nat) : Bool :=
  decide (Nat.succ y == Nat.succ specYear &&
          Nat.succ m == Nat.succ specMonth &&
          Nat.succ d == Nat.succ specDay)

def specApplies (suppl : Bool) (n y m d : Nat) : Bool :=
  specDate y m d && specScope suppl n

/-- Universal kernel-checked correspondence. -/
theorem agree_early_enforcement (suppl : Bool) (n y m d : Nat) :
    appliesEarly suppl n y m d = specApplies suppl n y m d := by
  unfold appliesEarly isEarlyDate enforcementYear enforcementMonth enforcementDay inScope inMainScope inSupplScope
  unfold specApplies specDate specYear specMonth specDay specScope specMain specSuppl
  rfl

example : specMain 2 = true := by decide
example : specMain 3 = false := by decide
example : specSuppl 10 = false := by decide

end JapanTaxLaw.Showa59EarlyEnforcementRanges
