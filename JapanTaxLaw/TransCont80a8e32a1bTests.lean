import JapanTaxLaw.TransCont80a8e32a1bSpec

namespace JapanTaxLaw.TransCont80a8e32a1b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont80a8e32a1b
