import JapanTaxLaw.TransContf7eee7b6ccSpec

namespace JapanTaxLaw.TransContf7eee7b6cc

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf7eee7b6cc
