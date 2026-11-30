import JapanTaxLaw.TransCont01128bec7cSpec

namespace JapanTaxLaw.TransCont01128bec7c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont01128bec7c
