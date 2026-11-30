import JapanTaxLaw.TransCont93c7f9ce73Spec

namespace JapanTaxLaw.TransCont93c7f9ce73

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont93c7f9ce73
