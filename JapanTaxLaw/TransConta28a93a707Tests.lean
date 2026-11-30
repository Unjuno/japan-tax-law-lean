import JapanTaxLaw.TransConta28a93a707Spec

namespace JapanTaxLaw.TransConta28a93a707

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta28a93a707
