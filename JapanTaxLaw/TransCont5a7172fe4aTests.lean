import JapanTaxLaw.TransCont5a7172fe4aSpec

namespace JapanTaxLaw.TransCont5a7172fe4a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont5a7172fe4a
