import JapanTaxLaw.TransCont8ccfcb1d95Spec

namespace JapanTaxLaw.TransCont8ccfcb1d95

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont8ccfcb1d95
