import JapanTaxLaw.TransCont880aca2696Spec

namespace JapanTaxLaw.TransCont880aca2696

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont880aca2696
