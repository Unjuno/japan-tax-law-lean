import JapanTaxLaw.TransCont0adedf1757Spec

namespace JapanTaxLaw.TransCont0adedf1757

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont0adedf1757
