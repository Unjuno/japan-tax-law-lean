import JapanTaxLaw.TransContdc2d90266eSpec

namespace JapanTaxLaw.TransContdc2d90266e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContdc2d90266e
