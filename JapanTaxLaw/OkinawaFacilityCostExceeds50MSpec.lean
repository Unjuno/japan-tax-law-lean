import JapanTaxLaw.OkinawaFacilityCostExceeds50M

/-
# OkinawaFacilityCostExceeds50MSpec — 沖縄振興不均一課税省令 3(2)(1)イ の独立定式

Pinned: law 404M50000008008, revision 404M50000008008_20020301_414M60000008019,
Article 3 Paragraph 2 Item 1 Subitem イ; needle 「…取得価額の合計額が
五千万円を超えるものであること」.

Independent restatement: the aggregate cost strictly above 50,000,000 yen
triggers the disqualifying exception. Agreement is a separate bridge.
-/

namespace JapanTaxLaw.OkinawaFacilityCostExceeds50M

/-- 独立定式: 五千万 = 50000000。 -/
def specThreshold : Nat := 50000000

/-- 独立定式: 50000000 < totalCost。 -/
def specExceeds (totalCost : Nat) : Bool :=
  specThreshold < totalCost

theorem agreeThreshold : costThreshold = specThreshold := by
  unfold costThreshold specThreshold
  rfl

theorem agreeExceeds (totalCost : Nat) :
    exceeds50M totalCost = specExceeds totalCost := by
  unfold exceeds50M specExceeds
  rw [agreeThreshold]

example : specExceeds 50000000 = false := by decide
example : specExceeds 50000001 = true := by decide

end JapanTaxLaw.OkinawaFacilityCostExceeds50M
