import JapanTaxLaw.TransContbbc7e9e14fSpec

namespace JapanTaxLaw.TransContbbc7e9e14f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContbbc7e9e14f
