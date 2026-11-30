import JapanTaxLaw.TransConta9d78b14cfSpec

namespace JapanTaxLaw.TransConta9d78b14cf

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta9d78b14cf
