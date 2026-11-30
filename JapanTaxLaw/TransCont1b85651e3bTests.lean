import JapanTaxLaw.TransCont1b85651e3bSpec

namespace JapanTaxLaw.TransCont1b85651e3b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont1b85651e3b
