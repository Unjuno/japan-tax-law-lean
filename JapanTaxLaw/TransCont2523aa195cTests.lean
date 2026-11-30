import JapanTaxLaw.TransCont2523aa195cSpec

namespace JapanTaxLaw.TransCont2523aa195c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont2523aa195c
