import JapanTaxLaw.TransCont7d21c9b024Spec

namespace JapanTaxLaw.TransCont7d21c9b024

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont7d21c9b024
