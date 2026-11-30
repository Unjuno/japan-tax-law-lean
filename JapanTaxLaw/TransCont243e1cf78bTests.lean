import JapanTaxLaw.TransCont243e1cf78bSpec

namespace JapanTaxLaw.TransCont243e1cf78b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont243e1cf78b
