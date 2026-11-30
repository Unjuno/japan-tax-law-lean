import JapanTaxLaw.TransCont49d9af7318Spec

namespace JapanTaxLaw.TransCont49d9af7318

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont49d9af7318
