import JapanTaxLaw.TransConta67d6fd892Spec

namespace JapanTaxLaw.TransConta67d6fd892

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta67d6fd892
