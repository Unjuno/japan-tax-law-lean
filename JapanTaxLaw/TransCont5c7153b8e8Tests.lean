import JapanTaxLaw.TransCont5c7153b8e8Spec

namespace JapanTaxLaw.TransCont5c7153b8e8

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont5c7153b8e8
