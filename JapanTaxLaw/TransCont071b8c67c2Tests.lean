import JapanTaxLaw.TransCont071b8c67c2Spec

namespace JapanTaxLaw.TransCont071b8c67c2

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont071b8c67c2
