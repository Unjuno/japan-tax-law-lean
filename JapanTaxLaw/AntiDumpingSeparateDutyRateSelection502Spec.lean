import JapanTaxLaw.AntiDumpingSeparateDutyRateSelection502

/-
# AntiDumpingSeparateDutyRateSelection502 spec — 第四条の独立定式

Sources (pinned): law 502CO0000000208, revision 502CO0000000208_20200917_502CO0000000279.
Only `spec*` definitions are used below; implementation constants are not reused.
-/

namespace JapanTaxLaw.AntiDumpingSeparateDutyRateSelection502

/-- 独立定式: 条約税率があればそれを、なければ別表税率。 -/
def specApplicableRate (scheduleRate : Nat) (treatyRate : Option Nat) : Nat :=
  Option.elim treatyRate scheduleRate (fun r => r)

/-- 独立定式: 別個に適用する関税の印。 -/
def specDuties : List Bool := [true, true]

/-- 独立定式: 関税の数。 -/
def specDutyCount : Nat := specDuties.length

/-- 独立定式: 別個適用は真。 -/
def specSeparateDuties : Bool := true

/-- 税率選択の一致（全分岐）。 -/
theorem spec_rate_agrees (s : Nat) (t : Option Nat) :
    applicableRate s t = specApplicableRate s t := by
  cases t <;> rfl

/-- 関税数の一致。 -/
theorem spec_count_agrees : dutyCount none = specDutyCount := rfl

/-- 別個適用の一致。 -/
theorem spec_separate_agrees : separateDuties = specSeparateDuties := rfl

end JapanTaxLaw.AntiDumpingSeparateDutyRateSelection502
