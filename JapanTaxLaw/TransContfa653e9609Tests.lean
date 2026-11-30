import JapanTaxLaw.TransContfa653e9609Spec

namespace JapanTaxLaw.TransContfa653e9609

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContfa653e9609
