import JapanTaxLaw.InheritanceTaxArt21_7Bracket4M6MSpec

/-!
# InheritanceTaxArt21_7Bracket4M6M tests — kernel-decided boundary checks

Pinned to law 325AC0000000073 / revision 325AC0000000073_20260401_506AC0000000008.
境界: 4000000/4000001 と 5999999/6000000/6000001（四百万超六百万以下）。
-/

namespace JapanTaxLaw.InheritanceTaxArt21_7Bracket4M6M

example : inBand 0 = false := by decide
example : inBand 1 = false := by decide
example : inBand 4000000 = false := by decide
example : inBand 4000001 = true := by decide
example : inBand 5000000 = true := by decide
example : inBand 5999999 = true := by decide
example : inBand 6000000 = true := by decide
example : inBand 6000001 = false := by decide
example : specInBand 4000000 = false := by decide
example : specInBand 6000000 = true := by decide

end JapanTaxLaw.InheritanceTaxArt21_7Bracket4M6M
