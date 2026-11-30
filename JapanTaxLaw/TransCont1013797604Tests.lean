import JapanTaxLaw.TransCont1013797604Spec

namespace JapanTaxLaw.TransCont1013797604

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont1013797604
