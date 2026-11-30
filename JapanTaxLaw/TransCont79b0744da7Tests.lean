import JapanTaxLaw.TransCont79b0744da7Spec

namespace JapanTaxLaw.TransCont79b0744da7

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont79b0744da7
