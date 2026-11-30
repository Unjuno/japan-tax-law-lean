import JapanTaxLaw.TransCont74ec5cfebdSpec

namespace JapanTaxLaw.TransCont74ec5cfebd

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont74ec5cfebd
