import JapanTaxLaw.TransCont292c1d5464Spec

namespace JapanTaxLaw.TransCont292c1d5464

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont292c1d5464
