import JapanTaxLaw.TransCont0e24f2b0f0Spec

namespace JapanTaxLaw.TransCont0e24f2b0f0

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont0e24f2b0f0
