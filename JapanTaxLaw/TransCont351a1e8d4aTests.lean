import JapanTaxLaw.TransCont351a1e8d4aSpec

namespace JapanTaxLaw.TransCont351a1e8d4a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont351a1e8d4a
