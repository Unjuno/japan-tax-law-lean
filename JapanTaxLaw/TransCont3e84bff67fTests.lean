import JapanTaxLaw.TransCont3e84bff67fSpec

namespace JapanTaxLaw.TransCont3e84bff67f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont3e84bff67f
