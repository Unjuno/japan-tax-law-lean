import JapanTaxLaw.TransContfe05728610Spec

namespace JapanTaxLaw.TransContfe05728610

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContfe05728610
