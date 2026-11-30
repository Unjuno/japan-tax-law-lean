import JapanTaxLaw.TransContf53a86aae9Spec

namespace JapanTaxLaw.TransContf53a86aae9

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf53a86aae9
