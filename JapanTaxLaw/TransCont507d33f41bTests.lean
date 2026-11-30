import JapanTaxLaw.TransCont507d33f41bSpec

namespace JapanTaxLaw.TransCont507d33f41b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont507d33f41b
