import JapanTaxLaw.TransCont52391664daSpec

namespace JapanTaxLaw.TransCont52391664da

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont52391664da
