import JapanTaxLaw.TransCont8fee6f7286Spec

namespace JapanTaxLaw.TransCont8fee6f7286

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont8fee6f7286
