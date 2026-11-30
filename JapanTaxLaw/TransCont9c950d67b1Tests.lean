import JapanTaxLaw.TransCont9c950d67b1Spec

namespace JapanTaxLaw.TransCont9c950d67b1

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont9c950d67b1
