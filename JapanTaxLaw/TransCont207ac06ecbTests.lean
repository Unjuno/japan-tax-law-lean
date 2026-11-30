import JapanTaxLaw.TransCont207ac06ecbSpec

namespace JapanTaxLaw.TransCont207ac06ecb

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont207ac06ecb
