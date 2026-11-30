import JapanTaxLaw.TransContad0c80774aSpec

namespace JapanTaxLaw.TransContad0c80774a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContad0c80774a
