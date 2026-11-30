import JapanTaxLaw.TransCont64f0d8edcaSpec

namespace JapanTaxLaw.TransCont64f0d8edca

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont64f0d8edca
