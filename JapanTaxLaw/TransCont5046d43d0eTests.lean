import JapanTaxLaw.TransCont5046d43d0eSpec

namespace JapanTaxLaw.TransCont5046d43d0e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont5046d43d0e
