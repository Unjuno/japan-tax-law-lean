import JapanTaxLaw.TransCont30c7091eb3Spec

namespace JapanTaxLaw.TransCont30c7091eb3

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont30c7091eb3
