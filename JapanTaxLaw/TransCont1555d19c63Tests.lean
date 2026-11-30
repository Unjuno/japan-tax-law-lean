import JapanTaxLaw.TransCont1555d19c63Spec

namespace JapanTaxLaw.TransCont1555d19c63

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont1555d19c63
