import JapanTaxLaw.TransCont0cd1f48660Spec

namespace JapanTaxLaw.TransCont0cd1f48660

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont0cd1f48660
