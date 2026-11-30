import JapanTaxLaw.TransConta2925f45f4Spec

namespace JapanTaxLaw.TransConta2925f45f4

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta2925f45f4
