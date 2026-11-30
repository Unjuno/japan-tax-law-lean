import JapanTaxLaw.TransCont63ec3f831eSpec

namespace JapanTaxLaw.TransCont63ec3f831e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont63ec3f831e
