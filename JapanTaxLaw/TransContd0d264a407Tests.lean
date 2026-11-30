import JapanTaxLaw.TransContd0d264a407Spec

namespace JapanTaxLaw.TransContd0d264a407

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContd0d264a407
