import JapanTaxLaw.ContentRound23999c834eSpec

namespace JapanTaxLaw.ContentRound23999c834e

example : unit = 100 := by rfl
example : truncateAmount 0 = 0 := by decide
example : truncateAmount (100 - 1) = 0 := by decide
example : truncateAmount 100 = 100 := by decide
example : truncateAmount (100 + 100) = 100 + 100 := by decide
example : truncateAmount (100 * 7) = 100 * 7 := by decide
example : specTruncate (100 * 7) = truncateAmount (100 * 7) := agree_spec_impl (100 * 7)

end JapanTaxLaw.ContentRound23999c834e
