import JapanTaxLaw.TransCont289a7a6e0fSpec

namespace JapanTaxLaw.TransCont289a7a6e0f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont289a7a6e0f
