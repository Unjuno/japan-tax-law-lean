import JapanTaxLaw.TransContd2d8b76711Spec

namespace JapanTaxLaw.TransContd2d8b76711

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd2d8b76711
