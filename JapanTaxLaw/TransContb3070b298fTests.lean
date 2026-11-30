import JapanTaxLaw.TransContb3070b298fSpec

namespace JapanTaxLaw.TransContb3070b298f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb3070b298f
