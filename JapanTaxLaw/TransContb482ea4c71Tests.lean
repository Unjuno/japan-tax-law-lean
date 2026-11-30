import JapanTaxLaw.TransContb482ea4c71Spec

namespace JapanTaxLaw.TransContb482ea4c71

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb482ea4c71
