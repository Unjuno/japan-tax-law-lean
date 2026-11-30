import JapanTaxLaw.TransCont5aab8c2bf7Spec

namespace JapanTaxLaw.TransCont5aab8c2bf7

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont5aab8c2bf7
