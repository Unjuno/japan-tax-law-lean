import JapanTaxLaw.TransConta70d76a864Spec

namespace JapanTaxLaw.TransConta70d76a864

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta70d76a864
