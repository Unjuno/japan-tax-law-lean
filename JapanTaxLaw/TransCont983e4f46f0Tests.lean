import JapanTaxLaw.TransCont983e4f46f0Spec

namespace JapanTaxLaw.TransCont983e4f46f0

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont983e4f46f0
