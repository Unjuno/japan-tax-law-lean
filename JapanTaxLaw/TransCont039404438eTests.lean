import JapanTaxLaw.TransCont039404438eSpec

namespace JapanTaxLaw.TransCont039404438e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont039404438e
