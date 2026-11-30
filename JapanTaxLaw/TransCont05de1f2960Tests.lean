import JapanTaxLaw.TransCont05de1f2960Spec

namespace JapanTaxLaw.TransCont05de1f2960

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont05de1f2960
