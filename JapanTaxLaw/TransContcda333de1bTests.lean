import JapanTaxLaw.TransContcda333de1bSpec

namespace JapanTaxLaw.TransContcda333de1b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContcda333de1b
