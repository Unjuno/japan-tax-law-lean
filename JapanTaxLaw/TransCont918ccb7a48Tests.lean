import JapanTaxLaw.TransCont918ccb7a48Spec

namespace JapanTaxLaw.TransCont918ccb7a48

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont918ccb7a48
