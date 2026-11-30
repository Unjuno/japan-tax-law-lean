import JapanTaxLaw.TransCont2da69a385cSpec

namespace JapanTaxLaw.TransCont2da69a385c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont2da69a385c
