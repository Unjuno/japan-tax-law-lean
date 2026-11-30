import JapanTaxLaw.TransConta54361a909Spec

namespace JapanTaxLaw.TransConta54361a909

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta54361a909
