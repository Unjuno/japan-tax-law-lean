import JapanTaxLaw.TransCont2615fd2161Spec

namespace JapanTaxLaw.TransCont2615fd2161

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont2615fd2161
