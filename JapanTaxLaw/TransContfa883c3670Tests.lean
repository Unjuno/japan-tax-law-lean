import JapanTaxLaw.TransContfa883c3670Spec

namespace JapanTaxLaw.TransContfa883c3670

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContfa883c3670
