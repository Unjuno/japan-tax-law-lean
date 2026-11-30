import JapanTaxLaw.TransContc0dee9c7bcSpec

namespace JapanTaxLaw.TransContc0dee9c7bc

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContc0dee9c7bc
