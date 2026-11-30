import JapanTaxLaw.TransCont7b4d4c52bcSpec

namespace JapanTaxLaw.TransCont7b4d4c52bc

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont7b4d4c52bc
