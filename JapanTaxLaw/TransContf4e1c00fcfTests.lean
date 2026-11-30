import JapanTaxLaw.TransContf4e1c00fcfSpec

namespace JapanTaxLaw.TransContf4e1c00fcf

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf4e1c00fcf
