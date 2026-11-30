import JapanTaxLaw.TransContb02e696428Spec

namespace JapanTaxLaw.TransContb02e696428

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb02e696428
