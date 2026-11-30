import JapanTaxLaw.TransCont310f94b385Spec

namespace JapanTaxLaw.TransCont310f94b385

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont310f94b385
