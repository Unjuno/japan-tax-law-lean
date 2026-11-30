import JapanTaxLaw.TransContf0c666e664Spec

namespace JapanTaxLaw.TransContf0c666e664

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf0c666e664
