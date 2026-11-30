import JapanTaxLaw.TransCont81df55e84cSpec

namespace JapanTaxLaw.TransCont81df55e84c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont81df55e84c
