import JapanTaxLaw.TransConta399e48d32Spec

namespace JapanTaxLaw.TransConta399e48d32

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta399e48d32
