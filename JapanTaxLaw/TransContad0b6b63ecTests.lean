import JapanTaxLaw.TransContad0b6b63ecSpec

namespace JapanTaxLaw.TransContad0b6b63ec

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContad0b6b63ec
