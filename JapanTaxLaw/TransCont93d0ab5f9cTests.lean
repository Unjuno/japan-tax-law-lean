import JapanTaxLaw.TransCont93d0ab5f9cSpec

namespace JapanTaxLaw.TransCont93d0ab5f9c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont93d0ab5f9c
