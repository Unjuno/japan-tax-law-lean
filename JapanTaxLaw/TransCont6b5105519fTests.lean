import JapanTaxLaw.TransCont6b5105519fSpec

namespace JapanTaxLaw.TransCont6b5105519f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont6b5105519f
