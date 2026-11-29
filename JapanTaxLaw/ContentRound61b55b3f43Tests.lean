import JapanTaxLaw.ContentRound61b55b3f43Spec

namespace JapanTaxLaw.ContentRound61b55b3f43

example : unit = 1000 := by rfl
example : truncateAmount 0 = 0 := by decide
example : truncateAmount (1000 - 1) = 0 := by decide
example : truncateAmount 1000 = 1000 := by decide
example : truncateAmount (1000 + 1000) = 1000 + 1000 := by decide
example : truncateAmount (1000 * 7) = 1000 * 7 := by decide
example : specTruncate (1000 * 7) = truncateAmount (1000 * 7) := agree_spec_impl (1000 * 7)

end JapanTaxLaw.ContentRound61b55b3f43
