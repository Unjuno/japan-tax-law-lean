import JapanTaxLaw.TransCont87b9df6a90Spec

namespace JapanTaxLaw.TransCont87b9df6a90

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont87b9df6a90
