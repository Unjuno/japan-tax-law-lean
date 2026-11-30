import JapanTaxLaw.TransCont3a30c0121aSpec

namespace JapanTaxLaw.TransCont3a30c0121a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont3a30c0121a
