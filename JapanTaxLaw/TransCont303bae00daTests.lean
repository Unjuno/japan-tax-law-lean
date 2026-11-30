import JapanTaxLaw.TransCont303bae00daSpec

namespace JapanTaxLaw.TransCont303bae00da

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont303bae00da
