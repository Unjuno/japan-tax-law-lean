import JapanTaxLaw.TransCont07cafe7eccSpec

namespace JapanTaxLaw.TransCont07cafe7ecc

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont07cafe7ecc
