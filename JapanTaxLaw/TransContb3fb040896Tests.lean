import JapanTaxLaw.TransContb3fb040896Spec

namespace JapanTaxLaw.TransContb3fb040896

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb3fb040896
