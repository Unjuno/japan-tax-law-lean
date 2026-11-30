import JapanTaxLaw.TransCont7fbd37ba30Spec

namespace JapanTaxLaw.TransCont7fbd37ba30

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont7fbd37ba30
