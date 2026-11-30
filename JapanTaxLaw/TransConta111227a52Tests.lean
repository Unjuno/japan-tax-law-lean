import JapanTaxLaw.TransConta111227a52Spec

namespace JapanTaxLaw.TransConta111227a52

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta111227a52
