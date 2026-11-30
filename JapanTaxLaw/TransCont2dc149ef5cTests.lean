import JapanTaxLaw.TransCont2dc149ef5cSpec

namespace JapanTaxLaw.TransCont2dc149ef5c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont2dc149ef5c
