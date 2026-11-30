import JapanTaxLaw.TransContd2eb135360Spec

namespace JapanTaxLaw.TransContd2eb135360

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd2eb135360
