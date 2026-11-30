import JapanTaxLaw.TransContd8863f4973Spec

namespace JapanTaxLaw.TransContd8863f4973

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd8863f4973
