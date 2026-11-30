import JapanTaxLaw.TransContf49a1f87aaSpec

namespace JapanTaxLaw.TransContf49a1f87aa

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf49a1f87aa
