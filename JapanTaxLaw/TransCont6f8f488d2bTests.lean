import JapanTaxLaw.TransCont6f8f488d2bSpec

namespace JapanTaxLaw.TransCont6f8f488d2b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont6f8f488d2b
