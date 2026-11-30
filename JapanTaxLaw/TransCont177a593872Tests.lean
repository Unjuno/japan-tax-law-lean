import JapanTaxLaw.TransCont177a593872Spec

namespace JapanTaxLaw.TransCont177a593872

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont177a593872
