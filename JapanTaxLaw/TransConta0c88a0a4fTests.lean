import JapanTaxLaw.TransConta0c88a0a4fSpec

namespace JapanTaxLaw.TransConta0c88a0a4f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta0c88a0a4f
