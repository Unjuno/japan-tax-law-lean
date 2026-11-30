import JapanTaxLaw.TransConta8719e6c70Spec

namespace JapanTaxLaw.TransConta8719e6c70

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta8719e6c70
