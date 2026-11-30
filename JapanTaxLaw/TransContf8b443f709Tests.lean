import JapanTaxLaw.TransContf8b443f709Spec

namespace JapanTaxLaw.TransContf8b443f709

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf8b443f709
