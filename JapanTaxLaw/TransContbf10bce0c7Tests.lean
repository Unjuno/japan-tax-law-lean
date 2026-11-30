import JapanTaxLaw.TransContbf10bce0c7Spec

namespace JapanTaxLaw.TransContbf10bce0c7

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContbf10bce0c7
