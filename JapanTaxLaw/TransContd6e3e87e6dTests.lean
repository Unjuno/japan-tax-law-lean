import JapanTaxLaw.TransContd6e3e87e6dSpec

namespace JapanTaxLaw.TransContd6e3e87e6d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd6e3e87e6d
