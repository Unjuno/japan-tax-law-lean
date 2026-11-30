import JapanTaxLaw.TransCont64f2789662Spec

namespace JapanTaxLaw.TransCont64f2789662

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont64f2789662
