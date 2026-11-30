import JapanTaxLaw.TransContb330300568Spec

namespace JapanTaxLaw.TransContb330300568

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb330300568
