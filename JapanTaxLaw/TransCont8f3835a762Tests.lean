import JapanTaxLaw.TransCont8f3835a762Spec

namespace JapanTaxLaw.TransCont8f3835a762

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont8f3835a762
