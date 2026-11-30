import JapanTaxLaw.TransCont0970cb3649Spec

namespace JapanTaxLaw.TransCont0970cb3649

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont0970cb3649
