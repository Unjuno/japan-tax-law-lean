import JapanTaxLaw.TransConta3120a6172Spec

namespace JapanTaxLaw.TransConta3120a6172

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta3120a6172
