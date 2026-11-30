import JapanTaxLaw.TransContd187a87bceSpec

namespace JapanTaxLaw.TransContd187a87bce

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd187a87bce
