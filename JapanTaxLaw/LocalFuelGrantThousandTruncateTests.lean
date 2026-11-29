import JapanTaxLaw.LocalFuelGrantThousandTruncate
import JapanTaxLaw.LocalFuelGrantThousandTruncateSpec

/-
# LocalFuelGrantThousandTruncateTests — 地方揮発油譲与税法施行規則 5 の kernel-decided 検証

Pinned: law 330AC0000000113 / Article 5.
Coverage: 千=1000, single-band truncation boundaries, impl/spec agreement.
-/

namespace JapanTaxLaw.LocalFuelGrantThousandTruncate

example : truncateUnit = 1000 := by decide
example : truncate 999 = 0 := by decide
example : truncate 1000 = 1000 := by decide
example : truncate 1499 = 1000 := by decide
example : truncate 1500 = 1000 := by decide

example : truncateUnit = specUnit := by decide
example : truncate 999 = specTruncate 999 := by decide
example : truncate 1499 = specTruncate 1499 := by decide
example : truncate 1500 = specTruncate 1500 := by decide

end JapanTaxLaw.LocalFuelGrantThousandTruncate
