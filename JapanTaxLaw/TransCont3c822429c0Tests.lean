import JapanTaxLaw.TransCont3c822429c0Spec

namespace JapanTaxLaw.TransCont3c822429c0

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont3c822429c0
