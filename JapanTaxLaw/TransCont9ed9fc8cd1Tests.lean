import JapanTaxLaw.TransCont9ed9fc8cd1Spec

namespace JapanTaxLaw.TransCont9ed9fc8cd1

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont9ed9fc8cd1
