import JapanTaxLaw.TransCont37923eac64Spec

namespace JapanTaxLaw.TransCont37923eac64

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont37923eac64
