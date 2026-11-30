import JapanTaxLaw.TransCont37c1aa080dSpec

namespace JapanTaxLaw.TransCont37c1aa080d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont37c1aa080d
