import JapanTaxLaw.TransCont8cbbf888b2Spec

namespace JapanTaxLaw.TransCont8cbbf888b2

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont8cbbf888b2
