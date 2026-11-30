import JapanTaxLaw.TransConta6f882f125Spec

namespace JapanTaxLaw.TransConta6f882f125

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta6f882f125
