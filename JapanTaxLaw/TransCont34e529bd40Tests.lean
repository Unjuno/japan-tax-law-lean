import JapanTaxLaw.TransCont34e529bd40Spec

namespace JapanTaxLaw.TransCont34e529bd40

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont34e529bd40
