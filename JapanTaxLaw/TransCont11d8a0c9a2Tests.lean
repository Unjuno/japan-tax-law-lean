import JapanTaxLaw.TransCont11d8a0c9a2Spec

namespace JapanTaxLaw.TransCont11d8a0c9a2

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont11d8a0c9a2
