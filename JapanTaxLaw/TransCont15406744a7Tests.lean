import JapanTaxLaw.TransCont15406744a7Spec

namespace JapanTaxLaw.TransCont15406744a7

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont15406744a7
