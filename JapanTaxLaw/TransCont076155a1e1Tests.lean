import JapanTaxLaw.TransCont076155a1e1Spec

namespace JapanTaxLaw.TransCont076155a1e1

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont076155a1e1
