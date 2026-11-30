import JapanTaxLaw.TransContbeab9af649Spec

namespace JapanTaxLaw.TransContbeab9af649

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContbeab9af649
