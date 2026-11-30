import JapanTaxLaw.TransCont2ae0be3ad6Spec

namespace JapanTaxLaw.TransCont2ae0be3ad6

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont2ae0be3ad6
