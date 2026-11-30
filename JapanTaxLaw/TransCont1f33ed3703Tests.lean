import JapanTaxLaw.TransCont1f33ed3703Spec

namespace JapanTaxLaw.TransCont1f33ed3703

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont1f33ed3703
