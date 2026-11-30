import JapanTaxLaw.TransCont3c4777a2cfSpec

namespace JapanTaxLaw.TransCont3c4777a2cf

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont3c4777a2cf
