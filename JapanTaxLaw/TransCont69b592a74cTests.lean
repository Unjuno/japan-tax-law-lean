import JapanTaxLaw.TransCont69b592a74cSpec

namespace JapanTaxLaw.TransCont69b592a74c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont69b592a74c
