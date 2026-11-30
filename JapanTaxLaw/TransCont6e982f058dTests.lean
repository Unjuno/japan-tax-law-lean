import JapanTaxLaw.TransCont6e982f058dSpec

namespace JapanTaxLaw.TransCont6e982f058d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont6e982f058d
