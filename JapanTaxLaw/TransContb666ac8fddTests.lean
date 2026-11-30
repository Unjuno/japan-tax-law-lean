import JapanTaxLaw.TransContb666ac8fddSpec

namespace JapanTaxLaw.TransContb666ac8fdd

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb666ac8fdd
