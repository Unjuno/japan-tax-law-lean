import JapanTaxLaw.TransCont3acc636e27Spec

namespace JapanTaxLaw.TransCont3acc636e27

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont3acc636e27
