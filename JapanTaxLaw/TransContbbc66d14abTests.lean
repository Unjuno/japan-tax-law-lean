import JapanTaxLaw.TransContbbc66d14abSpec

namespace JapanTaxLaw.TransContbbc66d14ab

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContbbc66d14ab
