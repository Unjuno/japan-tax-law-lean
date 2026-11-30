import JapanTaxLaw.TransContaefcd81086Spec

namespace JapanTaxLaw.TransContaefcd81086

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContaefcd81086
