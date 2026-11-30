import JapanTaxLaw.TransCont6a95b9dd5bSpec

namespace JapanTaxLaw.TransCont6a95b9dd5b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont6a95b9dd5b
