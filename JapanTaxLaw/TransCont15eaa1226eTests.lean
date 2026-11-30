import JapanTaxLaw.TransCont15eaa1226eSpec

namespace JapanTaxLaw.TransCont15eaa1226e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont15eaa1226e
