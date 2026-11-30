import JapanTaxLaw.TransCont75d19fc3c2Spec

namespace JapanTaxLaw.TransCont75d19fc3c2

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont75d19fc3c2
