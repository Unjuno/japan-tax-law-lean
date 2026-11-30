import JapanTaxLaw.TransCont8db0598fd6Spec

namespace JapanTaxLaw.TransCont8db0598fd6

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont8db0598fd6
