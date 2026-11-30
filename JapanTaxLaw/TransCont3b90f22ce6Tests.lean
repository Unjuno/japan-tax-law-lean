import JapanTaxLaw.TransCont3b90f22ce6Spec

namespace JapanTaxLaw.TransCont3b90f22ce6

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont3b90f22ce6
