import JapanTaxLaw.TransConta379118743Spec

namespace JapanTaxLaw.TransConta379118743

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta379118743
