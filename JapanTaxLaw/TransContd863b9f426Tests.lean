import JapanTaxLaw.TransContd863b9f426Spec

namespace JapanTaxLaw.TransContd863b9f426

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd863b9f426
