import JapanTaxLaw.TransConta2f5f98f17Spec

namespace JapanTaxLaw.TransConta2f5f98f17

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta2f5f98f17
