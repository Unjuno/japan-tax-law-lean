import JapanTaxLaw.TransCont166ad8f591Spec

namespace JapanTaxLaw.TransCont166ad8f591

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont166ad8f591
