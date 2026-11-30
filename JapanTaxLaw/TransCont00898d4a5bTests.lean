import JapanTaxLaw.TransCont00898d4a5bSpec

namespace JapanTaxLaw.TransCont00898d4a5b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont00898d4a5b
