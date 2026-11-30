import JapanTaxLaw.TransConta66c606de2Spec

namespace JapanTaxLaw.TransConta66c606de2

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta66c606de2
