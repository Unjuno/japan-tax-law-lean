import JapanTaxLaw.TransContb4a14792f1Spec

namespace JapanTaxLaw.TransContb4a14792f1

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb4a14792f1
