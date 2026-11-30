import JapanTaxLaw.TransConteb691bdf1dSpec

namespace JapanTaxLaw.TransConteb691bdf1d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConteb691bdf1d
