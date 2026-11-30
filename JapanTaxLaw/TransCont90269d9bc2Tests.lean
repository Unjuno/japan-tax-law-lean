import JapanTaxLaw.TransCont90269d9bc2Spec

namespace JapanTaxLaw.TransCont90269d9bc2

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont90269d9bc2
