import JapanTaxLaw.TransContb8cd7d3f1fSpec

namespace JapanTaxLaw.TransContb8cd7d3f1f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb8cd7d3f1f
