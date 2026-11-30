import JapanTaxLaw.TransCont78db3a2ec9Spec

namespace JapanTaxLaw.TransCont78db3a2ec9

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont78db3a2ec9
