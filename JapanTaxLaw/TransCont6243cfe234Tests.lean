import JapanTaxLaw.TransCont6243cfe234Spec

namespace JapanTaxLaw.TransCont6243cfe234

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont6243cfe234
