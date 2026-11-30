import JapanTaxLaw.TransContbfd2bb9fcfSpec

namespace JapanTaxLaw.TransContbfd2bb9fcf

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContbfd2bb9fcf
