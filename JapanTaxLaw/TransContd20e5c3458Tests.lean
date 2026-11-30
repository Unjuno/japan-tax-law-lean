import JapanTaxLaw.TransContd20e5c3458Spec

namespace JapanTaxLaw.TransContd20e5c3458

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd20e5c3458
