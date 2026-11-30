import JapanTaxLaw.TransCont1ae2fa211bSpec

namespace JapanTaxLaw.TransCont1ae2fa211b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont1ae2fa211b
