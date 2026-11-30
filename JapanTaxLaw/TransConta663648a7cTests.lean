import JapanTaxLaw.TransConta663648a7cSpec

namespace JapanTaxLaw.TransConta663648a7c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta663648a7c
