import JapanTaxLaw.TransContca6ae0301eSpec

namespace JapanTaxLaw.TransContca6ae0301e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContca6ae0301e
