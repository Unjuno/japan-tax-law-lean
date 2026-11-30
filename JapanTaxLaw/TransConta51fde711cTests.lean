import JapanTaxLaw.TransConta51fde711cSpec

namespace JapanTaxLaw.TransConta51fde711c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta51fde711c
