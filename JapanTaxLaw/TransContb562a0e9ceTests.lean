import JapanTaxLaw.TransContb562a0e9ceSpec

namespace JapanTaxLaw.TransContb562a0e9ce

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb562a0e9ce
