import JapanTaxLaw.TransCont364b12a5c2Spec

namespace JapanTaxLaw.TransCont364b12a5c2

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont364b12a5c2
