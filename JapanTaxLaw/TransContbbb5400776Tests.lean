import JapanTaxLaw.TransContbbb5400776Spec

namespace JapanTaxLaw.TransContbbb5400776

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContbbb5400776
