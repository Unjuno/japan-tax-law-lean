import JapanTaxLaw.TaxFinance

/-!
# CustomsTariffArt7NinetyDayPeriod — 関税定率法 art.7(3)(2) (九十日前から指定前日まで)

Pinned source:
  Law id: 143AC0000000054
  Revision: 143AC0000000054_20260601_508AC0000000005
  Enforcement: 2026-06-01

Normative unit: NORM|f5ccfdb5354c661246311b42bd0f9bcf37f687394e4581b092827b8edb93460f
Source path: LawBody[1]/MainProvision/MainProvision[16]/Article:7/Article#7/Paragraph#3/Item#2/ItemSentence/Column#2/Sentence#1
Verbatim unit: 「暫定措置がとられた日の九十日前の日と当該約束の違反があつた日とのいずれか遅い日以後第一項の規定による指定がされた日の前日までの期間」

Reading (verbatim): the period starts on the later of (a) 90 days before the
provisional-measure day and (b) the violation day, and ends the day before the
designation day (exclusive upper). All dates are caller-established Nat day
indices; the 90-day offset saturates at 0.

Scope: only this period predicate and the 90-day offset. The substantive
provisional measure, the violation determination and other paragraphs are NOT
MODELLED. One computable slice, not an article- or law-level completion claim.
-/

namespace JapanTaxLaw.CustomsTariffArt7NinetyDayPeriod

/-- 「九十日前」 in days. -/
def lookbackDays : Nat := 90

/-- The later of the two candidate start days. -/
def startDay (provisionalDay violationDay : Nat) : Nat :=
  max (provisionalDay - lookbackDays) violationDay

/-- Period: later-start inclusive, designation day exclusive. -/
def inPeriod (day provisionalDay violationDay designationDay : Nat) : Bool :=
  let s := startDay provisionalDay violationDay
  s <= day && day < designationDay

example : lookbackDays = 90 := by decide
example : startDay 100 50 = 10 := by decide
example : startDay 89 50 = 50 := by decide
example : inPeriod 9 100 50 100 = false := by decide
example : inPeriod 10 100 50 100 = true := by decide
example : inPeriod 99 100 50 100 = true := by decide
example : inPeriod 100 100 50 100 = false := by decide

end JapanTaxLaw.CustomsTariffArt7NinetyDayPeriod
