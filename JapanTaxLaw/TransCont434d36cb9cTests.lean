import JapanTaxLaw.TransCont434d36cb9cSpec

namespace JapanTaxLaw.TransCont434d36cb9c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont434d36cb9c
