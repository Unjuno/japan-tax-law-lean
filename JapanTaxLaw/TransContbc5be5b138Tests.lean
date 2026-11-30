import JapanTaxLaw.TransContbc5be5b138Spec

namespace JapanTaxLaw.TransContbc5be5b138

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContbc5be5b138
