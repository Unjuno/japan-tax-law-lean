import JapanTaxLaw.TransCont82a32a9a23Spec

namespace JapanTaxLaw.TransCont82a32a9a23

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont82a32a9a23
