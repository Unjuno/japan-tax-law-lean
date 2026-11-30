import JapanTaxLaw.TransCont2d8b39013dSpec

namespace JapanTaxLaw.TransCont2d8b39013d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont2d8b39013d
