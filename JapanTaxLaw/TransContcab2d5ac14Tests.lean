import JapanTaxLaw.TransContcab2d5ac14Spec

namespace JapanTaxLaw.TransContcab2d5ac14

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContcab2d5ac14
