import JapanTaxLaw.TransContd0d2eedbc9Spec

namespace JapanTaxLaw.TransContd0d2eedbc9

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd0d2eedbc9
