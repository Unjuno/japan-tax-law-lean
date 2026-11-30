import JapanTaxLaw.TransConta154e2f0f7Spec

namespace JapanTaxLaw.TransConta154e2f0f7

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta154e2f0f7
