import JapanTaxLaw.TransCont55c46cdcb1Spec

namespace JapanTaxLaw.TransCont55c46cdcb1

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont55c46cdcb1
