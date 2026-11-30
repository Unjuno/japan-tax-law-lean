import JapanTaxLaw.TransCont77aa9f8931Spec

namespace JapanTaxLaw.TransCont77aa9f8931

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont77aa9f8931
