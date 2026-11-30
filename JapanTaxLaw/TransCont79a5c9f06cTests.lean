import JapanTaxLaw.TransCont79a5c9f06cSpec

namespace JapanTaxLaw.TransCont79a5c9f06c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont79a5c9f06c
