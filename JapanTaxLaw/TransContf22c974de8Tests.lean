import JapanTaxLaw.TransContf22c974de8Spec

namespace JapanTaxLaw.TransContf22c974de8

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf22c974de8
