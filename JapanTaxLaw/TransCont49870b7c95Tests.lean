import JapanTaxLaw.TransCont49870b7c95Spec

namespace JapanTaxLaw.TransCont49870b7c95

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont49870b7c95
