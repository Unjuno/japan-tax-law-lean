import JapanTaxLaw.NuclearSiteLandOneYearWindow

/-
# NuclearSiteLandOneYearWindowSpec — 原子力立地不均一課税省令 1(1)(2) の独立定式

Pinned: law 413M60000008054, revision 413M60000008054_20250401_507M60000008028,
Article 1 Paragraph 1 Item 2; needle 「…取得の日の翌日から起算して一年以内に
…建設の着手があった場合…」.

Independent restatement: the land qualifies only if acquisition is on/after
public notice and construction starts strictly after acquisition but no later
than one year later. Agreement with the implementation is a separate bridge.
-/

namespace JapanTaxLaw.NuclearSiteLandOneYearWindow

/-- 独立定式: 一 = 1。 -/
def specYear : Nat := 1

/-- 独立定式: pub <= acq < start <= acq + oneYear。 -/
def specEligible (pubDay acqDay startDay oneYearDays : Nat) : Bool :=
  pubDay <= acqDay && acqDay < startDay && startDay <= acqDay + oneYearDays

theorem agreeYear : yearCount = specYear := by
  unfold yearCount specYear
  rfl

theorem agreeEligible (pubDay acqDay startDay oneYearDays : Nat) :
    eligibleLand pubDay acqDay startDay oneYearDays =
      specEligible pubDay acqDay startDay oneYearDays := by
  unfold eligibleLand specEligible
  rfl

example : specEligible 0 10 11 365 = true := by decide
example : specEligible 0 10 10 365 = false := by decide

end JapanTaxLaw.NuclearSiteLandOneYearWindow
