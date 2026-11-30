import JapanTaxLaw.TransCont4222418b96Spec

namespace JapanTaxLaw.TransCont4222418b96

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont4222418b96
