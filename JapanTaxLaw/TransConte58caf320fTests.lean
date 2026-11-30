import JapanTaxLaw.TransConte58caf320fSpec

namespace JapanTaxLaw.TransConte58caf320f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte58caf320f
