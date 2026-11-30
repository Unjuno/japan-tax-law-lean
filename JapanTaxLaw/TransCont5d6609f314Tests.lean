import JapanTaxLaw.TransCont5d6609f314Spec

namespace JapanTaxLaw.TransCont5d6609f314

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont5d6609f314
