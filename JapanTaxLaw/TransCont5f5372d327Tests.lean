import JapanTaxLaw.TransCont5f5372d327Spec

namespace JapanTaxLaw.TransCont5f5372d327

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont5f5372d327
