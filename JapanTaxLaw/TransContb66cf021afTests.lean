import JapanTaxLaw.TransContb66cf021afSpec

namespace JapanTaxLaw.TransContb66cf021af

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb66cf021af
