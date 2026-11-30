import JapanTaxLaw.TransCont54a32fa0acSpec

namespace JapanTaxLaw.TransCont54a32fa0ac

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont54a32fa0ac
