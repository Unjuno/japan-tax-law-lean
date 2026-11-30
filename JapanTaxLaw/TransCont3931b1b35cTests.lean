import JapanTaxLaw.TransCont3931b1b35cSpec

namespace JapanTaxLaw.TransCont3931b1b35c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont3931b1b35c
