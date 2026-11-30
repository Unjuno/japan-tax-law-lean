import JapanTaxLaw.TransCont9b0540dd2bSpec

namespace JapanTaxLaw.TransCont9b0540dd2b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont9b0540dd2b
