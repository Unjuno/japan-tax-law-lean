import JapanTaxLaw.TransContf050ac9a5bSpec

namespace JapanTaxLaw.TransContf050ac9a5b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf050ac9a5b
