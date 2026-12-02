import JapanTaxLaw.DefenseCorpPublicCapital100M
import JapanTaxLaw.DefenseCorpPublicCapital100MSpec

/-
# DefenseCorpPublicCapital100MTests — 防衛特別法人税省令 5(2)(1) の kernel-decided 検証

Pinned: law 507M60000040031 / revision 507M60000040031_20260414_508M60000040042.
Coverage: 一億=100000000, strict boundary (equal false / +1 true), impl/spec agreement.
-/

namespace JapanTaxLaw.DefenseCorpPublicCapital100M

example : capitalThreshold = 100000000 := by decide
example : exceeds100M 99999999 = false := by decide
example : exceeds100M 100000000 = false := by decide
example : exceeds100M 100000001 = true := by decide
example : exceeds100M 500000000 = true := by decide

example : capitalThreshold = specThreshold := by decide
example : exceeds100M 99999999 = specExceeds 99999999 := by decide
example : exceeds100M 100000000 = specExceeds 100000000 := by decide
example : exceeds100M 100000001 = specExceeds 100000001 := by decide

end JapanTaxLaw.DefenseCorpPublicCapital100M
