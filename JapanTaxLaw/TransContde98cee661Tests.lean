import JapanTaxLaw.TransContde98cee661Spec

namespace JapanTaxLaw.TransContde98cee661

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContde98cee661
