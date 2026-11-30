import JapanTaxLaw.TransContb77f23c364Spec

namespace JapanTaxLaw.TransContb77f23c364

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb77f23c364
