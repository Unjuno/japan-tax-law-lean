import JapanTaxLaw.TransCont515c55c9d0Spec

namespace JapanTaxLaw.TransCont515c55c9d0

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont515c55c9d0
