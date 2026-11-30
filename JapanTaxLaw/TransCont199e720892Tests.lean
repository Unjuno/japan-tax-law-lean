import JapanTaxLaw.TransCont199e720892Spec

namespace JapanTaxLaw.TransCont199e720892

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont199e720892
