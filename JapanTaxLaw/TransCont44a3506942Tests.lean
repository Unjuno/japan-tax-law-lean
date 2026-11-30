import JapanTaxLaw.TransCont44a3506942Spec

namespace JapanTaxLaw.TransCont44a3506942

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont44a3506942
