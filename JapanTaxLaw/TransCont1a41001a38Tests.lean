import JapanTaxLaw.TransCont1a41001a38Spec

namespace JapanTaxLaw.TransCont1a41001a38

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont1a41001a38
