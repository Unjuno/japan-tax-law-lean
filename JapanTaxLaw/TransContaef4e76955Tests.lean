import JapanTaxLaw.TransContaef4e76955Spec

namespace JapanTaxLaw.TransContaef4e76955

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContaef4e76955
