import JapanTaxLaw.TransCont789f0e2d93Spec

namespace JapanTaxLaw.TransCont789f0e2d93

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont789f0e2d93
