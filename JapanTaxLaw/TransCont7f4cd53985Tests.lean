import JapanTaxLaw.TransCont7f4cd53985Spec

namespace JapanTaxLaw.TransCont7f4cd53985

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont7f4cd53985
