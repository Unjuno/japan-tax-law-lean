import JapanTaxLaw.TransCont7494901be3Spec

namespace JapanTaxLaw.TransCont7494901be3

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont7494901be3
