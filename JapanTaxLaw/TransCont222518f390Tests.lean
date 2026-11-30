import JapanTaxLaw.TransCont222518f390Spec

namespace JapanTaxLaw.TransCont222518f390

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont222518f390
