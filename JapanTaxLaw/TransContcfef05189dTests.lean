import JapanTaxLaw.TransContcfef05189dSpec

namespace JapanTaxLaw.TransContcfef05189d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContcfef05189d
