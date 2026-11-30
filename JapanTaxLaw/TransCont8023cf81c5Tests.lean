import JapanTaxLaw.TransCont8023cf81c5Spec

namespace JapanTaxLaw.TransCont8023cf81c5

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont8023cf81c5
