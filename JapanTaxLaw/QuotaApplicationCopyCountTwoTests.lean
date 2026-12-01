import JapanTaxLaw.QuotaApplicationCopyCountTwo
import JapanTaxLaw.QuotaApplicationCopyCountTwoSpec

/-
# QuotaApplicationCopyCountTwoTests — 関税割当申請書提出部数 二通 の kernel-decided 検証

Pinned: law 347M50000040023 / revision 347M50000040023_20010106_412M50000040069.
Coverage: 二=2, 1/2/3 boundary checks, impl/spec agreement.
-/

namespace JapanTaxLaw.QuotaApplicationCopyCountTwo

example : copiesRequired = 2 := by decide
example : 1 != copiesRequired := by decide
example : 2 = copiesRequired := by decide
example : 3 != copiesRequired := by decide

example : copiesRequired = specCopies := by decide
example : specCopies = 2 := by decide
example : 1 != specCopies := by decide

end JapanTaxLaw.QuotaApplicationCopyCountTwo
