import JapanTaxLaw.TransCont21e962fbe3Spec

namespace JapanTaxLaw.TransCont21e962fbe3

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont21e962fbe3
