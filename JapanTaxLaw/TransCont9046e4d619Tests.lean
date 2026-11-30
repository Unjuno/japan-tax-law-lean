import JapanTaxLaw.TransCont9046e4d619Spec

namespace JapanTaxLaw.TransCont9046e4d619

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont9046e4d619
