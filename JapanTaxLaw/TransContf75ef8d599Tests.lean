import JapanTaxLaw.TransContf75ef8d599Spec

namespace JapanTaxLaw.TransContf75ef8d599

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContf75ef8d599
