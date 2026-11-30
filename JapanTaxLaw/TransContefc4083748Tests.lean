import JapanTaxLaw.TransContefc4083748Spec

namespace JapanTaxLaw.TransContefc4083748

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContefc4083748
