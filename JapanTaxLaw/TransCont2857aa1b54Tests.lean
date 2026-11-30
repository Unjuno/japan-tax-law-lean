import JapanTaxLaw.TransCont2857aa1b54Spec

namespace JapanTaxLaw.TransCont2857aa1b54

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont2857aa1b54
