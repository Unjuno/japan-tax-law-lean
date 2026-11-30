import JapanTaxLaw.TransCont9343b3f102Spec

namespace JapanTaxLaw.TransCont9343b3f102

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont9343b3f102
