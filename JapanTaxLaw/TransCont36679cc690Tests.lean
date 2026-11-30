import JapanTaxLaw.TransCont36679cc690Spec

namespace JapanTaxLaw.TransCont36679cc690

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont36679cc690
