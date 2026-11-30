import JapanTaxLaw.TransCont84a5639e63Spec

namespace JapanTaxLaw.TransCont84a5639e63

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont84a5639e63
