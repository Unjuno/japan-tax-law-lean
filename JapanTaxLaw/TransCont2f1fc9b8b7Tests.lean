import JapanTaxLaw.TransCont2f1fc9b8b7Spec

namespace JapanTaxLaw.TransCont2f1fc9b8b7

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont2f1fc9b8b7
