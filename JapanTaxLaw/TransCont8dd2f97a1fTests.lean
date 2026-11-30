import JapanTaxLaw.TransCont8dd2f97a1fSpec

namespace JapanTaxLaw.TransCont8dd2f97a1f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont8dd2f97a1f
