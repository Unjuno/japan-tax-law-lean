import JapanTaxLaw.TransContc3bd08c828Spec

namespace JapanTaxLaw.TransContc3bd08c828

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc3bd08c828
