import JapanTaxLaw.TransContb4405332eeSpec

namespace JapanTaxLaw.TransContb4405332ee

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb4405332ee
