import JapanTaxLaw.TransContbd98acb687Spec

namespace JapanTaxLaw.TransContbd98acb687

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContbd98acb687
