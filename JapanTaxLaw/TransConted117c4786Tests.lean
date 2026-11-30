import JapanTaxLaw.TransConted117c4786Spec

namespace JapanTaxLaw.TransConted117c4786

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConted117c4786
