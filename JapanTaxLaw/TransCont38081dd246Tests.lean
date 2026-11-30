import JapanTaxLaw.TransCont38081dd246Spec

namespace JapanTaxLaw.TransCont38081dd246

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont38081dd246
