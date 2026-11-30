import JapanTaxLaw.TransCont8fdf086e25Spec

namespace JapanTaxLaw.TransCont8fdf086e25

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont8fdf086e25
