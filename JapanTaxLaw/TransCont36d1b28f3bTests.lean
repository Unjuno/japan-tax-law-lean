import JapanTaxLaw.TransCont36d1b28f3bSpec

namespace JapanTaxLaw.TransCont36d1b28f3b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont36d1b28f3b
