import JapanTaxLaw.TransCont7ffa5d4c17Spec

namespace JapanTaxLaw.TransCont7ffa5d4c17

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont7ffa5d4c17
