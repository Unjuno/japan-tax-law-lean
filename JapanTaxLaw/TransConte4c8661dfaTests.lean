import JapanTaxLaw.TransConte4c8661dfaSpec

namespace JapanTaxLaw.TransConte4c8661dfa

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte4c8661dfa
