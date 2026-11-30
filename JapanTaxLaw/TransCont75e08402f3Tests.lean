import JapanTaxLaw.TransCont75e08402f3Spec

namespace JapanTaxLaw.TransCont75e08402f3

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont75e08402f3
