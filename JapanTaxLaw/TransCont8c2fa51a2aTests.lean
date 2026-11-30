import JapanTaxLaw.TransCont8c2fa51a2aSpec

namespace JapanTaxLaw.TransCont8c2fa51a2a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont8c2fa51a2a
