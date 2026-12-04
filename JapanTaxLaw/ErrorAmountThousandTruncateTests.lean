import JapanTaxLaw.ErrorAmountThousandTruncate
import JapanTaxLaw.ErrorAmountThousandTruncateSpec

/-
# ErrorAmountThousandTruncateTests — law 346M50000008013 art.5 の kernel-decided 検証

Pinned: law 346M50000008013 / Article 5.
Coverage: 千=1000, single-band truncation boundaries, impl/spec agreement.
-/

namespace JapanTaxLaw.ErrorAmountThousandTruncate

example : truncateUnit = 1000 := by decide
example : truncate 999 = 0 := by decide
example : truncate 1000 = 1000 := by decide
example : truncate 1499 = 1000 := by decide
example : truncate 1500 = 1000 := by decide

example : truncateUnit = specUnit := by decide
example : truncate 999 = specTruncate 999 := by decide
example : truncate 1499 = specTruncate 1499 := by decide
example : truncate 1500 = specTruncate 1500 := by decide

end JapanTaxLaw.ErrorAmountThousandTruncate
