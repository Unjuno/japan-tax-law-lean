import JapanTaxLaw.TransConted19d39754Spec

namespace JapanTaxLaw.TransConted19d39754

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConted19d39754
