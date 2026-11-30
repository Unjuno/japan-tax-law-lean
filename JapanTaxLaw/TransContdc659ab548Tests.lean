import JapanTaxLaw.TransContdc659ab548Spec

namespace JapanTaxLaw.TransContdc659ab548

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContdc659ab548
