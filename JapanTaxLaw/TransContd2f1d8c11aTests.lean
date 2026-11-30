import JapanTaxLaw.TransContd2f1d8c11aSpec

namespace JapanTaxLaw.TransContd2f1d8c11a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd2f1d8c11a
