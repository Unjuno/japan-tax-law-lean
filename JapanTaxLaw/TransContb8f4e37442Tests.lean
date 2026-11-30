import JapanTaxLaw.TransContb8f4e37442Spec

namespace JapanTaxLaw.TransContb8f4e37442

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContb8f4e37442
