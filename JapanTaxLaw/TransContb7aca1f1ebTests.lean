import JapanTaxLaw.TransContb7aca1f1ebSpec

namespace JapanTaxLaw.TransContb7aca1f1eb

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb7aca1f1eb
