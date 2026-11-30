import JapanTaxLaw.TransCont8e5db6aaafSpec

namespace JapanTaxLaw.TransCont8e5db6aaaf

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont8e5db6aaaf
