import JapanTaxLaw.TransCont81845b92dcSpec

namespace JapanTaxLaw.TransCont81845b92dc

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont81845b92dc
