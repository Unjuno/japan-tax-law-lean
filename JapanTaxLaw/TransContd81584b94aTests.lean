import JapanTaxLaw.TransContd81584b94aSpec

namespace JapanTaxLaw.TransContd81584b94a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd81584b94a
