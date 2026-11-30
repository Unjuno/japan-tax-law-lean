import JapanTaxLaw.TransCont14c5058171Spec

namespace JapanTaxLaw.TransCont14c5058171

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont14c5058171
