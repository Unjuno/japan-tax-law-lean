import JapanTaxLaw.TransCont70bcba6b5cSpec

namespace JapanTaxLaw.TransCont70bcba6b5c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont70bcba6b5c
