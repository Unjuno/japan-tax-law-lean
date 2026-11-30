import JapanTaxLaw.TransConta19c8fecf5Spec

namespace JapanTaxLaw.TransConta19c8fecf5

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta19c8fecf5
