import JapanTaxLaw.TransCont3200137706Spec

namespace JapanTaxLaw.TransCont3200137706

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont3200137706
