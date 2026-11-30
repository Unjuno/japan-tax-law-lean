import JapanTaxLaw.TransCont6023cdee97Spec

namespace JapanTaxLaw.TransCont6023cdee97

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont6023cdee97
