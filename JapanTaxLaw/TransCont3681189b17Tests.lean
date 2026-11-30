import JapanTaxLaw.TransCont3681189b17Spec

namespace JapanTaxLaw.TransCont3681189b17

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont3681189b17
