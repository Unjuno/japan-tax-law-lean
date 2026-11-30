import JapanTaxLaw.TransCont354f6ec7c1Spec

namespace JapanTaxLaw.TransCont354f6ec7c1

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont354f6ec7c1
