import JapanTaxLaw.TransContcac0e32632Spec

namespace JapanTaxLaw.TransContcac0e32632

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContcac0e32632
