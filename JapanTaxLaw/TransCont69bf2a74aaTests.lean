import JapanTaxLaw.TransCont69bf2a74aaSpec

namespace JapanTaxLaw.TransCont69bf2a74aa

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont69bf2a74aa
