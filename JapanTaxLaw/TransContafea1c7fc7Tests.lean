import JapanTaxLaw.TransContafea1c7fc7Spec

namespace JapanTaxLaw.TransContafea1c7fc7

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContafea1c7fc7
