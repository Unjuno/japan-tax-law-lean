import JapanTaxLaw.TransCont1ea9cee741Spec

namespace JapanTaxLaw.TransCont1ea9cee741

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont1ea9cee741
