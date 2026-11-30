import JapanTaxLaw.TransContd38b5a8d92Spec

namespace JapanTaxLaw.TransContd38b5a8d92

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd38b5a8d92
