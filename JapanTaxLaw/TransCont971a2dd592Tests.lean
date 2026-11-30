import JapanTaxLaw.TransCont971a2dd592Spec

namespace JapanTaxLaw.TransCont971a2dd592

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont971a2dd592
