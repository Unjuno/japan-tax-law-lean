import JapanTaxLaw.TransConta3ba60ba7cSpec

namespace JapanTaxLaw.TransConta3ba60ba7c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta3ba60ba7c
