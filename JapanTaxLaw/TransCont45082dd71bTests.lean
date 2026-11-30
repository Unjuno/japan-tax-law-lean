import JapanTaxLaw.TransCont45082dd71bSpec

namespace JapanTaxLaw.TransCont45082dd71b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont45082dd71b
