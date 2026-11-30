import JapanTaxLaw.TransCont467cf34d4eSpec

namespace JapanTaxLaw.TransCont467cf34d4e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont467cf34d4e
