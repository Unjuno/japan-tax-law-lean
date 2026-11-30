import JapanTaxLaw.TransContcd8176ea2dSpec

namespace JapanTaxLaw.TransContcd8176ea2d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContcd8176ea2d
