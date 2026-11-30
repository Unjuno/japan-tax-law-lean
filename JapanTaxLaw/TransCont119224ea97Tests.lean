import JapanTaxLaw.TransCont119224ea97Spec

namespace JapanTaxLaw.TransCont119224ea97

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont119224ea97
