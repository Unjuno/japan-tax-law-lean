import JapanTaxLaw.TransCont95b51039f0Spec

namespace JapanTaxLaw.TransCont95b51039f0

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont95b51039f0
