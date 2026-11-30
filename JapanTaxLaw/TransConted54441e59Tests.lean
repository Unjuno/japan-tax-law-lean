import JapanTaxLaw.TransConted54441e59Spec

namespace JapanTaxLaw.TransConted54441e59

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConted54441e59
