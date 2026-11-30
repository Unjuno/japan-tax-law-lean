import JapanTaxLaw.TransCont8cba04b1a1Spec

namespace JapanTaxLaw.TransCont8cba04b1a1

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont8cba04b1a1
