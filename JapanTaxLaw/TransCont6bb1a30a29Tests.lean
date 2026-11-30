import JapanTaxLaw.TransCont6bb1a30a29Spec

namespace JapanTaxLaw.TransCont6bb1a30a29

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont6bb1a30a29
