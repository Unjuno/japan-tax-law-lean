import JapanTaxLaw.TransConta024c1f97cSpec

namespace JapanTaxLaw.TransConta024c1f97c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta024c1f97c
