import JapanTaxLaw.TransContefd36ecf80Spec

namespace JapanTaxLaw.TransContefd36ecf80

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContefd36ecf80
