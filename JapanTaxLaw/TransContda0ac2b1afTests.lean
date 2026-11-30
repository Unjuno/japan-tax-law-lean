import JapanTaxLaw.TransContda0ac2b1afSpec

namespace JapanTaxLaw.TransContda0ac2b1af

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContda0ac2b1af
