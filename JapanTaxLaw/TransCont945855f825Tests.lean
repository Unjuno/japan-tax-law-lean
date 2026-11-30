import JapanTaxLaw.TransCont945855f825Spec

namespace JapanTaxLaw.TransCont945855f825

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont945855f825
