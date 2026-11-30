import JapanTaxLaw.TransCont2082e07f4cSpec

namespace JapanTaxLaw.TransCont2082e07f4c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont2082e07f4c
