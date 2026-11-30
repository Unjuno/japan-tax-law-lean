import JapanTaxLaw.TransCont7456a0708aSpec

namespace JapanTaxLaw.TransCont7456a0708a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont7456a0708a
