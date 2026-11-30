import JapanTaxLaw.TransCont00a80c876bSpec

namespace JapanTaxLaw.TransCont00a80c876b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont00a80c876b
