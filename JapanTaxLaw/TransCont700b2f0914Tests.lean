import JapanTaxLaw.TransCont700b2f0914Spec

namespace JapanTaxLaw.TransCont700b2f0914

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont700b2f0914
