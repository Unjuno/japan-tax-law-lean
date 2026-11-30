import JapanTaxLaw.TransCont8f2efd02d4Spec

namespace JapanTaxLaw.TransCont8f2efd02d4

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont8f2efd02d4
