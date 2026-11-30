import JapanTaxLaw.TransCont026fb8bb6eSpec

namespace JapanTaxLaw.TransCont026fb8bb6e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont026fb8bb6e
