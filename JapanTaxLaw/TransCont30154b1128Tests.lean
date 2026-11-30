import JapanTaxLaw.TransCont30154b1128Spec

namespace JapanTaxLaw.TransCont30154b1128

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont30154b1128
