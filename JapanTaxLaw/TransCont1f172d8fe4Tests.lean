import JapanTaxLaw.TransCont1f172d8fe4Spec

namespace JapanTaxLaw.TransCont1f172d8fe4

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont1f172d8fe4
