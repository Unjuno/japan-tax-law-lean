import JapanTaxLaw.TransConta4765da0d2Spec

namespace JapanTaxLaw.TransConta4765da0d2

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta4765da0d2
