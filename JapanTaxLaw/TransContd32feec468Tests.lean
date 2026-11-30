import JapanTaxLaw.TransContd32feec468Spec

namespace JapanTaxLaw.TransContd32feec468

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd32feec468
