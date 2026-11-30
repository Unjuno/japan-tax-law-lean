import JapanTaxLaw.TransCont63b1c6cf31Spec

namespace JapanTaxLaw.TransCont63b1c6cf31

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont63b1c6cf31
