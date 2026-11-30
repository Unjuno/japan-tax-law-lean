import JapanTaxLaw.TransCont5f9bb0d8eaSpec

namespace JapanTaxLaw.TransCont5f9bb0d8ea

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont5f9bb0d8ea
