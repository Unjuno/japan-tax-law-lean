import JapanTaxLaw.TransContc42d9968ebSpec

namespace JapanTaxLaw.TransContc42d9968eb

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc42d9968eb
