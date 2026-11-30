import JapanTaxLaw.TransCont032260bcceSpec

namespace JapanTaxLaw.TransCont032260bcce

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont032260bcce
