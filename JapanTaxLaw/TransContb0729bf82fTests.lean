import JapanTaxLaw.TransContb0729bf82fSpec

namespace JapanTaxLaw.TransContb0729bf82f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb0729bf82f
