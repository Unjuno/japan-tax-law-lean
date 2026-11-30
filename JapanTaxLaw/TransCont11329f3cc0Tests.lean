import JapanTaxLaw.TransCont11329f3cc0Spec

namespace JapanTaxLaw.TransCont11329f3cc0

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont11329f3cc0
