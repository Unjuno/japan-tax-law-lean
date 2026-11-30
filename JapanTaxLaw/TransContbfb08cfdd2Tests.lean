import JapanTaxLaw.TransContbfb08cfdd2Spec

namespace JapanTaxLaw.TransContbfb08cfdd2

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContbfb08cfdd2
