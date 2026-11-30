import JapanTaxLaw.TransCont94a6ead871Spec

namespace JapanTaxLaw.TransCont94a6ead871

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont94a6ead871
