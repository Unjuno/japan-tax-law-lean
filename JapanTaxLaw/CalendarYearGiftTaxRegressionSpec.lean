import JapanTaxLaw.SpecialGiftRateSpec

/-!
# Calendar-year gift-tax composition regression

Pinned statutory sources (CurrentEnforced in `data/INVENTORY.json`):

* 相続税法 (`325AC0000000073`), revision
  `325AC0000000073_20260401_506AC0000000008`, enforced 2026-04-01,
  SHA-256 `C01BB9BE910CE849C82E26F1DD5D262DDF5BB55A1BF042512451460F275043A7`.
  Art. 21-5: 「贈与税については、課税価格から六十万円を控除する。」
  Art. 21-7: the general progressive table, including 10% through ¥2,000,000.
* 租税特別措置法 (`332AC0000000026`), revision
  `332AC0000000026_20261101_507AC0000000013`, enforced 2026-11-01,
  SHA-256 `E6E6013BBC0608C6B48DEA01D50AC847C3E5D094F0420223171FFE1B5CF8D5EE`.
  Art. 70の2の4(1): 「相続税法第二十一条の五の規定にかかわらず、課税価格から百十万円を控除する。」
  Paragraph 2 deems the deducted amount to have been deducted under art. 21-5
  for other gift-tax law provisions.
  Art. 70の2の5(1): for qualifying lineal-ascendant gifts to recipients who
  were at least 18 on January 1 of the gift year, the tax after the preceding
  article's deduction uses the special table instead of art. 21-7.

Independent composition restatement for exactly one gift-class taxable amount
in a calendar year, with no other gifts: apply the ¥1,100,000 art. 70の2の4
deduction in either eligibility branch, then use the special table iff both
caller-established art. 70の2の5(1) conditions hold, otherwise use art. 21-7.
The amount passed here is already the gift's taxable value before these
deductions. The model does not calculate art. 21-2 valuation or aggregation.
This is a bounded integration slice, not a full annual gift-tax return model.

Out of scope: art. 21-6 spouse deduction; art. 70の2の5(2) mid-year lineal
relationship rule, (3) mixed special/general property apportionment, (4)
filing conditions and (5) settlement-tax cross-reference; other gifts,
valuation, foreign tax credits and legal interpretation of eligibility.
Human legal review remains pending.
-/

namespace JapanTaxLaw

open JapanTaxLaw.TaxFinance

/-- Independent direct restatement of the art. 21-7 general rate table. -/
def specCalendarGeneralPortion (x : Money) : Money :=
  if x ≤ 2_000_000 then x * 10 / 100
  else if x ≤ 3_000_000 then 200_000 + (x - 2_000_000) * 15 / 100
  else if x ≤ 4_000_000 then 350_000 + (x - 3_000_000) * 20 / 100
  else if x ≤ 6_000_000 then 550_000 + (x - 4_000_000) * 30 / 100
  else if x ≤ 10_000_000 then 1_150_000 + (x - 6_000_000) * 40 / 100
  else if x ≤ 15_000_000 then 2_750_000 + (x - 10_000_000) * 45 / 100
  else if x ≤ 30_000_000 then 5_000_000 + (x - 15_000_000) * 50 / 100
  else 12_500_000 + (x - 30_000_000) * 55 / 100

/-- Art. 70の2の4(1) residual taxable amount; subtraction saturates at zero. -/
def specAfterCalendarGiftDeduction (x : Money) : Money :=
  if x ≤ 1_100_000 then 0 else x - 1_100_000

/-- Independent composition of art. 70の2の4 and the alternative art. 21-7 /
    art. 70の2の5(1) rate tables. -/
def specCalendarYearGiftTax (facts : SpecSpecialGiftFacts) (x : Money) : Money :=
  let residual := specAfterCalendarGiftDeduction x
  if specSpecialGiftEligible facts then specSpecialGiftPortionTaxDirect residual
  else specCalendarGeneralPortion residual

def calendarYearGiftRegressionAmounts : List Money :=
  [0, 600_000, 999_999, 1_000_000, 1_099_999, 1_100_000, 1_100_001,
   1_600_000, 3_100_000, 4_100_000, 5_100_000]

def calendarGeneralRegressionAgrees : Bool :=
  calendarYearGiftRegressionAmounts.all fun x =>
    specialGiftTax ⟨false, true⟩ x == specCalendarYearGiftTax ⟨false, true⟩ x

def calendarIneligibleAgeRegressionAgrees : Bool :=
  calendarYearGiftRegressionAmounts.all fun x =>
    specialGiftTax ⟨true, false⟩ x == specCalendarYearGiftTax ⟨true, false⟩ x

def calendarSpecialRegressionAgrees : Bool :=
  calendarYearGiftRegressionAmounts.all fun x =>
    specialGiftTax ⟨true, true⟩ x == specCalendarYearGiftTax ⟨true, true⟩ x

-- The named example from the task: nonqualifying ¥1,000,000 single gift has
-- zero calendar-year tax after the ¥1,100,000 deduction. The prior fallback
-- to `giftTax` applied only ¥600,000 and returned ¥40,000.
example : specCalendarYearGiftTax ⟨false, true⟩ 1_000_000 = 0 := by decide
example : specialGiftTax ⟨false, true⟩ 1_000_000 = 0 := by decide
example : specialGiftTax ⟨true, false⟩ 1_000_000 = 0 := by decide
example : specialGiftTax ⟨true, true⟩ 1_000_000 = 0 := by decide

-- Threshold and route-selection witnesses, independently restated.
example : specCalendarGeneralPortion (specAfterCalendarGiftDeduction 1_100_001) = 0 := by decide
example : specCalendarGeneralPortion (specAfterCalendarGiftDeduction 1_100_010) = 1 := by decide
example : specCalendarYearGiftTax ⟨false, true⟩ 1_600_000 = 50_000 := by decide
example : specCalendarYearGiftTax ⟨false, true⟩ 5_100_000 = 550_000 := by decide
example : specCalendarYearGiftTax ⟨true, true⟩ 5_100_000 = 500_000 := by decide

example : calendarGeneralRegressionAgrees = true := by decide
example : calendarIneligibleAgeRegressionAgrees = true := by decide
example : calendarSpecialRegressionAgrees = true := by decide

end JapanTaxLaw
