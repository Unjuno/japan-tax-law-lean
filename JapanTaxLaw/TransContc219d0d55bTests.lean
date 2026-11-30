import JapanTaxLaw.TransContc219d0d55bSpec

namespace JapanTaxLaw.TransContc219d0d55b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc219d0d55b
