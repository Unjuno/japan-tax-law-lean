import JapanTaxLaw.TransConteb1c92461dSpec

namespace JapanTaxLaw.TransConteb1c92461d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConteb1c92461d
