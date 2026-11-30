import JapanTaxLaw.TransContd6575a409dSpec

namespace JapanTaxLaw.TransContd6575a409d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd6575a409d
