import JapanTaxLaw.UnForcesLocalTaxEnforcementDateReiwa1

/-
# UnForcesLocalTaxEnforcementDateReiwa1Spec — independent spec for 国連軍地位協定地方税法特例法 附則第一条

Pinned source:
  Law id: 329AC0000000188
  Revision: 329AC0000000188_20260401_508AC0000000002
  原文逐語: 「この法律は、令和元年十月一日から施行する。」
  Normative unit: NORM|4303a6182f29bd933ffe0e2e380d797092080be2e5ae9b041074114820723301

This module carries its OWN date components and a distinct successor-shifted
equality formula, `decide (succ y == succ 1 && succ m == succ 10 && succ d == succ 1)`,
rather than the impl's bare decimal comparisons. It reuses NO implementation
definition inside its `spec*` defs; the universal `agree_enforcement_date`
theorem is the only bridge, and the kernel checks it by definitional equality
(axiom-free). Statutory literals 1, 10, 1 verified against 原文
(一 = 1, 十 = 10, 一 = 1).

Not modelled: Gregorian conversion and other supplementary articles.
-/

namespace JapanTaxLaw.UnForcesLocalTaxEnforcementDateReiwa1

def specEraYear : Nat := 1
def specMonth : Nat := 10
def specDay : Nat := 1

def specIsEnforcementDate (y m d : Nat) : Bool :=
  decide (Nat.succ y == Nat.succ specEraYear &&
          Nat.succ m == Nat.succ specMonth &&
          Nat.succ d == Nat.succ specDay)

theorem agree_enforcement_date (y m d : Nat) :
    isEnforcementDate y m d = specIsEnforcementDate y m d := by
  unfold isEnforcementDate enforcementEraYear enforcementMonth enforcementDay
  unfold specIsEnforcementDate specEraYear specMonth specDay
  rfl

example : specIsEnforcementDate 1 10 1 = true := by decide
example : specIsEnforcementDate 1 9 1 = false := by decide

end JapanTaxLaw.UnForcesLocalTaxEnforcementDateReiwa1
