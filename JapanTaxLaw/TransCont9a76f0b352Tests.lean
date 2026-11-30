import JapanTaxLaw.TransCont9a76f0b352Spec

namespace JapanTaxLaw.TransCont9a76f0b352

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont9a76f0b352
