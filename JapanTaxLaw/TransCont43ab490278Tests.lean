import JapanTaxLaw.TransCont43ab490278Spec

namespace JapanTaxLaw.TransCont43ab490278

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont43ab490278
