import JapanTaxLaw.TransContbcebd46eb3Spec

namespace JapanTaxLaw.TransContbcebd46eb3

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContbcebd46eb3
