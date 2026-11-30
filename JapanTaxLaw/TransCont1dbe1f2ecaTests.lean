import JapanTaxLaw.TransCont1dbe1f2ecaSpec

namespace JapanTaxLaw.TransCont1dbe1f2eca

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont1dbe1f2eca
