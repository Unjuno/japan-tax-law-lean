import JapanTaxLaw.TransCont38d200eb20Spec

namespace JapanTaxLaw.TransCont38d200eb20

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont38d200eb20
