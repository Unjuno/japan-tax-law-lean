import JapanTaxLaw.TransConta6d0aa4a92Spec

namespace JapanTaxLaw.TransConta6d0aa4a92

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta6d0aa4a92
