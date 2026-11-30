import JapanTaxLaw.TransCont41cd7d8700Spec

namespace JapanTaxLaw.TransCont41cd7d8700

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont41cd7d8700
