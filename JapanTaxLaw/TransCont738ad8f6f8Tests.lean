import JapanTaxLaw.TransCont738ad8f6f8Spec

namespace JapanTaxLaw.TransCont738ad8f6f8

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont738ad8f6f8
