import JapanTaxLaw.TransContbfc9d92864Spec

namespace JapanTaxLaw.TransContbfc9d92864

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContbfc9d92864
