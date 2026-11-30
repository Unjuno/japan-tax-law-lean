import JapanTaxLaw.TransCont78010a2cc3Spec

namespace JapanTaxLaw.TransCont78010a2cc3

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont78010a2cc3
