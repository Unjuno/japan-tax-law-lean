import JapanTaxLaw.TransCont147e1482c7Spec

namespace JapanTaxLaw.TransCont147e1482c7

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont147e1482c7
