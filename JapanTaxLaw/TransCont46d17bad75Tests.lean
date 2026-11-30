import JapanTaxLaw.TransCont46d17bad75Spec

namespace JapanTaxLaw.TransCont46d17bad75

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont46d17bad75
