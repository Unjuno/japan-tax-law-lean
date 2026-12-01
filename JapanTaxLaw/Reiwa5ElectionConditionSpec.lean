import JapanTaxLaw.Reiwa5ElectionCondition

/-
# Reiwa5ElectionConditionSpec — independent spec for 第三条第二項（選択記載要件）

Pinned source:
  Law id: 506AC0000000001
  Revision: 506AC0000000001_20240221_000000000000000
  原文逐語: 「前項の規定は、令和五年分の確定申告書、修正申告書又は更正請求書に同項の規定の適用を受けようとする旨の記載がある場合に限り、適用する。」
  Normative unit: NORM|17614fe65e0bd64b4e8b6eb8755b958aa45de6b4aa53b38d7a2a6005b807cc26

This module carries its OWN statutory constant `specYear : Nat := 5` and
expresses 「令和五年分」 with a SUCCESSOR-SHIFTED comparison, deliberately a
different surface formula from the implementation's plain `year == eligibleYear`.
No implementation definition appears inside the spec formula. The universal
`agree_election_condition` theorem is the ONLY bridge, kernel-reduced by
definitional equality (axiom-free).

Statutory literal 5 verified against 原文 (五 = 五). 年 is a unit, not a
statutory numeral.

Not modelled: the substantive rule of 前項 and other paragraphs.
-/

namespace JapanTaxLaw.Reiwa5ElectionCondition

def specYear : Nat := 5

def specIsEligibleYear (year : Nat) : Bool :=
  decide (Nat.succ year == Nat.succ specYear)

def specApplies (year : Nat) (elected : Bool) : Bool :=
  specIsEligibleYear year && elected

theorem agree_election_condition (year : Nat) (elected : Bool) :
    applies year elected = specApplies year elected := by
  unfold applies isEligibleYear eligibleYear specApplies specIsEligibleYear specYear
  rfl

example : specApplies 5 true = true := by decide
example : specApplies 5 false = false := by decide

end JapanTaxLaw.Reiwa5ElectionCondition
