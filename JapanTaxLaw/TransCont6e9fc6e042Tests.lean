import JapanTaxLaw.TransCont6e9fc6e042Spec

namespace JapanTaxLaw.TransCont6e9fc6e042

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont6e9fc6e042
