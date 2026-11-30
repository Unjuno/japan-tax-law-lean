import JapanTaxLaw.TransCont3b5e7a4f50Spec

namespace JapanTaxLaw.TransCont3b5e7a4f50

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont3b5e7a4f50
