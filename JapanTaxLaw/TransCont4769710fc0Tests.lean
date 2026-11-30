import JapanTaxLaw.TransCont4769710fc0Spec

namespace JapanTaxLaw.TransCont4769710fc0

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont4769710fc0
