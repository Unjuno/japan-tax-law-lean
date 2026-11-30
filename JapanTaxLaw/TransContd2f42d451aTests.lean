import JapanTaxLaw.TransContd2f42d451aSpec

namespace JapanTaxLaw.TransContd2f42d451a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd2f42d451a
