import JapanTaxLaw.TransContaedad67509Spec

namespace JapanTaxLaw.TransContaedad67509

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContaedad67509
