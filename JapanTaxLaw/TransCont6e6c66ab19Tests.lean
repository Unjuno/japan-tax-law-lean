import JapanTaxLaw.TransCont6e6c66ab19Spec

namespace JapanTaxLaw.TransCont6e6c66ab19

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont6e6c66ab19
