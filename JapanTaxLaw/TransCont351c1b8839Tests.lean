import JapanTaxLaw.TransCont351c1b8839Spec

namespace JapanTaxLaw.TransCont351c1b8839

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont351c1b8839
