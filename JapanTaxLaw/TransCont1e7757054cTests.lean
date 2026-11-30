import JapanTaxLaw.TransCont1e7757054cSpec

namespace JapanTaxLaw.TransCont1e7757054c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont1e7757054c
