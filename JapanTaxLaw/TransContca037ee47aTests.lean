import JapanTaxLaw.TransContca037ee47aSpec

namespace JapanTaxLaw.TransContca037ee47a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContca037ee47a
