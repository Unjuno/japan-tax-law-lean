import JapanTaxLaw.TransCont91a0833bf8Spec

namespace JapanTaxLaw.TransCont91a0833bf8

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont91a0833bf8
