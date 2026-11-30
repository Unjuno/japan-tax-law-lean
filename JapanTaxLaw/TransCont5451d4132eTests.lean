import JapanTaxLaw.TransCont5451d4132eSpec

namespace JapanTaxLaw.TransCont5451d4132e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont5451d4132e
