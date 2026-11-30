import JapanTaxLaw.TransCont3ed40ef2b5Spec

namespace JapanTaxLaw.TransCont3ed40ef2b5

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont3ed40ef2b5
