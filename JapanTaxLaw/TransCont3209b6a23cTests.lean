import JapanTaxLaw.TransCont3209b6a23cSpec

namespace JapanTaxLaw.TransCont3209b6a23c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont3209b6a23c
