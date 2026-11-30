import JapanTaxLaw.TransCont094f48009bSpec

namespace JapanTaxLaw.TransCont094f48009b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont094f48009b
