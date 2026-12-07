import JapanTaxLaw.LandValueTaxRuleArt3_6_2TeachingHours680

/-
# LandValueTaxRuleArt3_6_2TeachingHours680Spec — 地価税法施行規則 3(6)(2) の独立定式

Pinned: law 403M50000040031, revision 403M50000040031_20260401_508M60000040010,
Article 3 Paragraph 6 Item 2; needle 「…六百八十時間以上であること」.

Independent restatement: annual teaching hours must be at least 680.
Agreement with the implementation is a separate bridge.
-/

namespace JapanTaxLaw.LandValueTaxRuleArt3_6_2TeachingHours680

/-- 独立定式: 六百八十 = 680。 -/
def specHours : Nat := 680

/-- 独立定式: 680 <= hours。 -/
def specQualifies (hours : Nat) : Bool :=
  specHours <= hours

theorem agreeHours : requiredHours = specHours := by rfl

theorem agreeQualifies (hours : Nat) :
    qualifies hours = specQualifies hours := by
  unfold qualifies specQualifies
  rw [agreeHours]

example : specQualifies 680 = true := by decide
example : specQualifies 679 = false := by decide

end JapanTaxLaw.LandValueTaxRuleArt3_6_2TeachingHours680
